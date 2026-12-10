;; Simple backward chainer specialized for propositional calculus (see
;; https://en.wikipedia.org/wiki/Hilbert_system for more information).

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; Define backward chainer ;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;; Base cases (Łukasiewicz's P2)
(= (bc $_ (: ax₁ (→ $𝜑 (→ $𝜓 $𝜑))))
   (: ax₁ (→ $𝜑 (→ $𝜓 $𝜑))))
(= (bc $_ (: ax₂ (→ (→ $𝜑 (→ $𝜓 $𝜒)) (→ (→ $𝜑 $𝜓) (→ $𝜑 $𝜒)))))
   (: ax₂ (→ (→ $𝜑 (→ $𝜓 $𝜒)) (→ (→ $𝜑 $𝜓) (→ $𝜑 $𝜒)))))
(= (bc $_ (: ax₃ (→ (→ (¬ $𝜑) (¬ $𝜓)) (→ $𝜓 $𝜑))))
   (: ax₃ (→ (→ (¬ $𝜑) (¬ $𝜓)) (→ $𝜓 $𝜑))))

;; Recursive step (modus ponens)
(= (bc (S $k) (: (mp $f $x) $b))
   (let* (((: $f (→ $a $b)) (bc $k (: $f (→ $a $b))))
          ((: $x $a) (bc $k (: $x $a))))
     (: (mp $f $x) $b)))

;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; Test backward chainer ;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;

;; impid, expected result is:
;; (: (mp ax₂ ax₁) (→ (→ 𝜑 𝜓) (→ 𝜑 𝜑)))
!(bc (S Z) (: $x (→ (→ 𝜑 𝜓) (→ 𝜑 𝜑))))

;; pm2.43, expected result is:
;; (: (mp (mp ax₂ ax₂) (mp ax₂ ax₁)) (→ (→ 𝜑 (→ 𝜑 𝜓)) (→ 𝜑 𝜓)))
!(bc (S (S Z)) (: $x (→ (→ 𝜑 (→ 𝜑 𝜓)) (→ 𝜑 𝜓))))

;; imim2, expected simplest result (not necessarily the output one) is:
;; (: (mp (mp ax₂ (mp ax₁ ax₂)) ax₁) (→ (→ 𝜑 𝜓) (→ (→ 𝜒 𝜑) (→ 𝜒 𝜓))))
!(once (bc (S (S (S Z))) (: $x (→ (→ 𝜑 𝜓) (→ (→ 𝜒 𝜑) (→ 𝜒 𝜓))))))

;; jarr, expected simplest result (not necessarily the output one) is:
;; (: (mp (mp (mp (mp ax₂ ax₂) ax₁) (mp (mp ax₂ ax₂) ax₁)) (mp (mp ax₂ ax₂) ax₁))
;;    (→ (→ (→ 𝜑 𝜓) 𝜒) (→ 𝜓 𝜒)))
!(once (bc (S (S (S (S Z)))) (: $x (→ (→ (→ 𝜑 𝜓) 𝜒) (→ 𝜓 𝜒)))))
