From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] haskellPackages: unbreak packages
Date: Mon, 14 Apr 2025 18:35:12 +0000
Message-ID: <398636.patch.52e4eb59c2d2@nixpkgs.nixlore.dev>
In-Reply-To: <398636@nixpkgs.nixlore.dev>
References: <398636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398636/commits/52e4eb59c2d25387f229e90aa7a633a80a619045
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Built via maintainers/scripts/haskell/unbreak.nu.
---
 .../configuration-hackage2nix/broken.yaml     |  28 -----
 .../transitive-broken.yaml                    |  46 --------
 .../haskell-modules/hackage-packages.nix      | 101 ------------------
 3 files changed, 175 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
index a4748e9db1dd..ceb81b299089 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
@@ -383,7 +383,6 @@ broken-packages:
   - berp # failure in job https://hydra.nixos.org/build/233243070 at 2023-09-02
   - bert # failure in job https://hydra.nixos.org/build/233195424 at 2023-09-02
   - besout # failure in job https://hydra.nixos.org/build/233194433 at 2023-09-02
-  - betacode # failure in job https://hydra.nixos.org/build/233193221 at 2023-09-02
   - bet # failure in job https://hydra.nixos.org/build/233205655 at 2023-09-02
   - betris # failure in job https://hydra.nixos.org/build/233200110 at 2023-09-02
   - bff-mono # failure in job https://hydra.nixos.org/build/252710505 at 2024-03-16
@@ -489,7 +488,6 @@ broken-packages:
   - blosum # failure in job https://hydra.nixos.org/build/233198029 at 2023-09-02
   - blubber-server # failure in job https://hydra.nixos.org/build/233199530 at 2023-09-02
   - bludigon # failure in job https://hydra.nixos.org/build/233248190 at 2023-09-02
-  - bluefin-algae # failure in job https://hydra.nixos.org/build/270092011 at 2024-08-31
   - Blueprint # failure in job https://hydra.nixos.org/build/233252987 at 2023-09-02
   - bluetileutils # failure in job https://hydra.nixos.org/build/233197334 at 2023-09-02
   - blunk-hask-tests # failure in job https://hydra.nixos.org/build/233240288 at 2023-09-02
@@ -561,7 +559,6 @@ broken-packages:
   - butter # failure in job https://hydra.nixos.org/build/233212117 at 2023-09-02
   - buttplug-hs-core # failure in job https://hydra.nixos.org/build/233223928 at 2023-09-02
   - bv-sized-lens # failure in job https://hydra.nixos.org/build/233237486 at 2023-09-02
-  - byline # failure in job https://hydra.nixos.org/build/233231017 at 2023-09-02
   - by-other-names # failure in job https://hydra.nixos.org/build/252732245 at 2024-03-16
   - bytearray-parsing # failure in job https://hydra.nixos.org/build/233244355 at 2023-09-02
   - bytepatch # failure in job https://hydra.nixos.org/build/236678340 at 2023-10-04
@@ -1105,7 +1102,6 @@ broken-packages:
   - data-diverse-lens # failure in job https://hydra.nixos.org/build/233221672 at 2023-09-02
   - datadog # failure in job https://hydra.nixos.org/build/233191124 at 2023-09-02
   - data-easy # failure in job https://hydra.nixos.org/build/233250802 at 2023-09-02
-  - data-embed # failure in job https://hydra.nixos.org/build/233201230 at 2023-09-02
   - data-emoticons # failure in job https://hydra.nixos.org/build/233255035 at 2023-09-02
   - data-filepath # failure in job https://hydra.nixos.org/build/233243231 at 2023-09-02
   - data-fin # failure in job https://hydra.nixos.org/build/233216426 at 2023-09-02
@@ -1567,7 +1563,6 @@ broken-packages:
   - explicit-constraint-lens # failure in job https://hydra.nixos.org/build/233230188 at 2023-09-02
   - explicit-determinant # failure in job https://hydra.nixos.org/build/233246543 at 2023-09-02
   - explicit-iomodes # failure in job https://hydra.nixos.org/build/233247342 at 2023-09-02
-  - exploring-interpreters # failure in job https://hydra.nixos.org/build/233254448 at 2023-09-02
   - exposed-containers # failure in job https://hydra.nixos.org/build/233200558 at 2023-09-02
   - expression-parser # failure in job https://hydra.nixos.org/build/233250586 at 2023-09-02
   - expressions # failure in job https://hydra.nixos.org/build/233212192 at 2023-09-02
@@ -1725,7 +1720,6 @@ broken-packages:
   - fmark # failure in job https://hydra.nixos.org/build/233196159 at 2023-09-02
   - FModExRaw # failure in job https://hydra.nixos.org/build/233259032 at 2023-09-02
   - fn-extra # failure in job https://hydra.nixos.org/build/252737996 at 2024-03-16
-  - fold-debounce-conduit # failure in job https://hydra.nixos.org/build/233195249 at 2023-09-02
   - foldl-exceptions # failure in job https://hydra.nixos.org/build/252719821 at 2024-03-16
   - foldl-incremental # failure in job https://hydra.nixos.org/build/233201921 at 2023-09-02
   - foldl-statistics # failure in job https://hydra.nixos.org/build/233243724 at 2023-09-02
@@ -1774,7 +1768,6 @@ broken-packages:
   - freenect # failure in job https://hydra.nixos.org/build/233196105 at 2023-09-02
   - free-operational # failure in job https://hydra.nixos.org/build/233201565 at 2023-09-02
   - freer-effects # failure in job https://hydra.nixos.org/build/233214270 at 2023-09-02
-  - freer-simple # failure in job https://hydra.nixos.org/build/233243415 at 2023-09-02
   - freesect # failure in job https://hydra.nixos.org/build/233218671 at 2023-09-02
   - freesound # failure in job https://hydra.nixos.org/build/233240464 at 2023-09-02
   - free-theorems-counterexamples # failure in job https://hydra.nixos.org/build/233231989 at 2023-09-02
@@ -1951,7 +1944,6 @@ broken-packages:
   - gh-labeler # failure in job https://hydra.nixos.org/build/233233139 at 2023-09-02
   - giak # failure in job https://hydra.nixos.org/build/233242229 at 2023-09-02
   - gibberish # failure in job https://hydra.nixos.org/build/255688714 at 2024-04-16
-  - gi-clutter # failure in job https://hydra.nixos.org/build/233252753 at 2023-09-02
   - gi-coglpango # failure in job https://hydra.nixos.org/build/233194401 at 2023-09-02
   - Gifcurry # failure in job https://hydra.nixos.org/build/233200204 at 2023-09-02
   - gi-gio-hs-list-model # failure in job https://hydra.nixos.org/build/233241640 at 2023-09-02
@@ -2388,7 +2380,6 @@ broken-packages:
   - heckle # failure in job https://hydra.nixos.org/build/233228954 at 2023-09-02
   - heddit # failure in job https://hydra.nixos.org/build/233229058 at 2023-09-02
   - hedgehog-checkers # failure in job https://hydra.nixos.org/build/233229405 at 2023-09-02
-  - hedgehog-fakedata # failure in job https://hydra.nixos.org/build/252721345 at 2024-03-16
   - hedgehog-generic # failure in job https://hydra.nixos.org/build/233204695 at 2023-09-02
   - hedgehog-gen # failure in updateAutotoolsGnuConfigScriptsPhase in job https://hydra.nixos.org/build/237243271 at 2023-10-21
   - hedgehog-golden # failure in job https://hydra.nixos.org/build/233219619 at 2023-09-02
@@ -2621,7 +2612,6 @@ broken-packages:
   - hopencc # failure in job https://hydra.nixos.org/build/233192954 at 2023-09-02
   - hopencl # failure in job https://hydra.nixos.org/build/233249443 at 2023-09-02
   - HOpenCV # failure in job https://hydra.nixos.org/build/233255422 at 2023-09-02
-  - hopenpgp-tools # failure in job https://hydra.nixos.org/build/252729842 at 2024-03-16
   - hopfield # failure in job https://hydra.nixos.org/build/233598214 at 2023-09-02
   - hoppy-generator # failure in job https://hydra.nixos.org/build/233240608 at 2023-09-02
   - hops # failure in job https://hydra.nixos.org/build/233207172 at 2023-09-02
@@ -2888,7 +2878,6 @@ broken-packages:
   - hw-prim-bits # failure in job https://hydra.nixos.org/build/233246627 at 2023-09-02
   - hw-simd-cli # failure in job https://hydra.nixos.org/build/233223251 at 2023-09-02
   - hwsl2 # failure in job https://hydra.nixos.org/build/233203941 at 2023-09-02
-  - hw-streams # failure in job https://hydra.nixos.org/build/233250370 at 2023-09-02
   - hw-tar # failure in job https://hydra.nixos.org/build/233219650 at 2023-09-02
   - hw-xml # failure in job https://hydra.nixos.org/build/233197758 at 2023-09-02
   - hx # failure in job https://hydra.nixos.org/build/233225223 at 2023-09-02
@@ -2987,7 +2976,6 @@ broken-packages:
   - inj-base # failure in job https://hydra.nixos.org/build/233198720 at 2023-09-02
   - inject-function # failure in job https://hydra.nixos.org/build/233252462 at 2023-09-02
   - injections # failure in job https://hydra.nixos.org/build/233207796 at 2023-09-02
-  - inline-asm # failure in job https://hydra.nixos.org/build/252725932 at 2024-03-16
   - inline-c-cuda # failure in job https://hydra.nixos.org/build/237234701 at 2023-10-21
   - inline-c-objc # failure in job https://hydra.nixos.org/build/233223704 at 2023-09-02
   - inline-r # failure in job https://hydra.nixos.org/build/233210520 at 2023-09-02
@@ -3418,7 +3406,6 @@ broken-packages:
   - listlike-instances # failure in job https://hydra.nixos.org/build/233238303 at 2023-09-02
   - list-mux # failure in job https://hydra.nixos.org/build/233206407 at 2023-09-02
   - list-prompt # failure in job https://hydra.nixos.org/build/233235855 at 2023-09-02
-  - list-shuffle # failure in job https://hydra.nixos.org/build/241416196 at 2023-11-19
   - list-singleton # failure in job https://hydra.nixos.org/build/252723010 at 2024-03-16
   - list-t-http-client # failure in job https://hydra.nixos.org/build/233239262 at 2023-09-02
   - list-t-libcurl # failure in job https://hydra.nixos.org/build/233237389 at 2023-09-02
@@ -3677,7 +3664,6 @@ broken-packages:
   - Mobile-Legends-Hack-Cheats # failure in job https://hydra.nixos.org/build/233194849 at 2023-09-02
   - mockazo # failure in job https://hydra.nixos.org/build/233234923 at 2023-09-02
   - mock-httpd # failure in job https://hydra.nixos.org/build/233191481 at 2023-09-02
-  - mock-time # failure in job https://hydra.nixos.org/build/252737870 at 2024-03-16
   - modbus-tcp # failure in job https://hydra.nixos.org/build/233230661 at 2023-09-02
   - model # failure in job https://hydra.nixos.org/build/233211330 at 2023-09-02
   - modelicaparser # failure in job https://hydra.nixos.org/build/233207575 at 2023-09-02
@@ -3716,7 +3702,6 @@ broken-packages:
   - monadlog # failure in job https://hydra.nixos.org/build/233210391 at 2023-09-02
   - monad-log # failure in job https://hydra.nixos.org/build/233235588 at 2023-09-02
   - monad-logger-prefix # failure in job https://hydra.nixos.org/build/233194845 at 2023-09-02
-  - monad-logger-syslog # failure in job https://hydra.nixos.org/build/233238581 at 2023-09-02
   - monad-lrs # failure in job https://hydra.nixos.org/build/233204729 at 2023-09-02
   - monad-mersenne-random # failure in job https://hydra.nixos.org/build/233219918 at 2023-09-02
   - monad-mock # failure in job https://hydra.nixos.org/build/233211936 at 2023-09-02
@@ -3757,7 +3742,6 @@ broken-packages:
   - monoid-owns # failure in job https://hydra.nixos.org/build/233259043 at 2023-09-02
   - monoidplus # failure in job https://hydra.nixos.org/build/233226759 at 2023-09-02
   - monoids # failure in job https://hydra.nixos.org/build/233231684 at 2023-09-02
-  - monomer-hagrid # failure in job https://hydra.nixos.org/build/252729072 at 2024-03-16
   - monopati # failure in job https://hydra.nixos.org/build/233234119 at 2023-09-02
   - months # failure in job https://hydra.nixos.org/build/267981052 at 2024-07-31
   - monus # failure in job https://hydra.nixos.org/build/233252424 at 2023-09-02
@@ -4014,10 +3998,7 @@ broken-packages:
   - oeis2 # failure in job https://hydra.nixos.org/build/233199597 at 2023-09-02
   - OGDF # failure in job https://hydra.nixos.org/build/233200888 at 2023-09-02
   - OGL # failure in job https://hydra.nixos.org/build/233255135 at 2023-09-02
-  - ogma-language-c # failure in job https://hydra.nixos.org/build/233228824 at 2023-09-02
   - ogma-language-cocospec # failure in job https://hydra.nixos.org/build/233235359 at 2023-09-02
-  - ogma-language-jsonspec # failure in job https://hydra.nixos.org/build/255671054 at 2024-04-16
-  - ogma-language-smv # failure in job https://hydra.nixos.org/build/233239832 at 2023-09-02
   - ogmarkup # failure in job https://hydra.nixos.org/build/233229980 at 2023-09-02
   - ohhecs # failure in job https://hydra.nixos.org/build/267987310 at 2024-07-31
   - ohloh-hs # failure in job https://hydra.nixos.org/build/233228177 at 2023-09-02
@@ -4077,7 +4058,6 @@ broken-packages:
   - opentelemetry-extra # failure in job https://hydra.nixos.org/build/233194254 at 2023-09-02
   - opentelemetry-http-client # failure in job https://hydra.nixos.org/build/233221983 at 2023-09-02
   - opentheory-char # failure in job https://hydra.nixos.org/build/233222347 at 2023-09-02
-  - opentracing # failure in job https://hydra.nixos.org/build/233218638 at 2023-09-02
   - opentype # failure in job https://hydra.nixos.org/build/233213443 at 2023-09-02
   - OpenVGRaw # failure in job https://hydra.nixos.org/build/233254457 at 2023-09-02
   - Operads # failure in job https://hydra.nixos.org/build/233233055 at 2023-09-02
@@ -4443,12 +4423,10 @@ broken-packages:
   - polysemy-kvstore # failure in job https://hydra.nixos.org/build/233229745 at 2023-09-02
   - polysemy-managed # failure in job https://hydra.nixos.org/build/233221190 at 2023-09-02
   - polysemy-optics # failure in job https://hydra.nixos.org/build/233219159 at 2023-09-02
-  - polysemy-process # failure in job https://hydra.nixos.org/build/233238650 at 2023-09-02
   - polysemy-readline # failure in job https://hydra.nixos.org/build/233219007 at 2023-09-02
   - polysemy-req # failure in job https://hydra.nixos.org/build/233224435 at 2023-09-02
   - polysemy-several # failure in job https://hydra.nixos.org/build/233216921 at 2023-09-02
   - polysemy-socket # failure in job https://hydra.nixos.org/build/233195754 at 2023-09-02
-  - polysemy-test # failure in job https://hydra.nixos.org/build/236686974 at 2023-10-04
   - polysemy-zoo # failure in job https://hydra.nixos.org/build/255673786 at 2024-04-16
   - polyseq # failure in job https://hydra.nixos.org/build/233191210 at 2023-09-02
   - polytypeable # failure in job https://hydra.nixos.org/build/233211797 at 2023-09-02
@@ -4979,7 +4957,6 @@ broken-packages:
   - sandwich-contexts # failure in job https://hydra.nixos.org/build/282178661 at 2024-12-23
   - sarasvati # failure in job https://hydra.nixos.org/build/233208235 at 2023-09-02
   - satchmo-backends # failure in job https://hydra.nixos.org/build/233228506 at 2023-09-02
-  - satchmo # failure in job https://hydra.nixos.org/build/252712042 at 2024-03-16
   - satchmo-minisat # failure in job https://hydra.nixos.org/build/233229585 at 2023-09-02
   - sat # failure in job https://hydra.nixos.org/build/233225713 at 2023-09-02
   - Saturnin # failure in job https://hydra.nixos.org/build/233227938 at 2023-09-02
@@ -5267,7 +5244,6 @@ broken-packages:
   - slack-notify-haskell # failure in job https://hydra.nixos.org/build/233249025 at 2023-09-02
   - slack-progressbar # failure in job https://hydra.nixos.org/build/252722423 at 2024-03-16
   - slack-verify # failure in job https://hydra.nixos.org/build/233206026 at 2023-09-02
-  - slack-web # failure in job https://hydra.nixos.org/build/252724144 at 2024-03-16
   - sliceofpy # failure in job https://hydra.nixos.org/build/233224418 at 2023-09-02
   - slidemews # failure in job https://hydra.nixos.org/build/233205910 at 2023-09-02
   - Slides # failure in job https://hydra.nixos.org/build/233201684 at 2023-09-02
@@ -5345,7 +5321,6 @@ broken-packages:
   - socketed # failure in job https://hydra.nixos.org/build/233210087 at 2023-09-02
   - socketio # failure in job https://hydra.nixos.org/build/233214659 at 2023-09-02
   - socket-sctp # failure in job https://hydra.nixos.org/build/233228125 at 2023-09-02
-  - socket-unix # failure in job https://hydra.nixos.org/build/233238226 at 2023-09-02
   - sodium # failure in job https://hydra.nixos.org/build/233213989 at 2023-09-02
   - soegtk # failure in job https://hydra.nixos.org/build/233198991 at 2023-09-02
   - softfloat-hs # failure in job https://hydra.nixos.org/build/233205242 at 2023-09-02
@@ -5993,7 +5968,6 @@ broken-packages:
   - type-indexed-queues # failure in job https://hydra.nixos.org/build/233197833 at 2023-09-02
   - type-interpreter # failure in job https://hydra.nixos.org/build/233192182 at 2023-09-02
   - type-int # failure in job https://hydra.nixos.org/build/233245978 at 2023-09-02
-  - typelet # failure in job https://hydra.nixos.org/build/276367145 at 2024-11-06
   - type-level-bst # failure in job https://hydra.nixos.org/build/233202030 at 2023-09-02
   - type-level-natural-number-induction # failure in job https://hydra.nixos.org/build/233259499 at 2023-09-02
   - type-level-natural-number-operations # failure in job https://hydra.nixos.org/build/233198314 at 2023-09-02
@@ -6154,7 +6128,6 @@ broken-packages:
   - vector-conduit # failure in job https://hydra.nixos.org/build/233237284 at 2023-09-02
   - vector-doublezip # failure in job https://hydra.nixos.org/build/233252979 at 2023-09-02
   - vector-endian # failure in job https://hydra.nixos.org/build/233237355 at 2023-09-02
-  - vector-fftw # failure in job https://hydra.nixos.org/build/233221978 at 2023-09-02
   - vector-functorlazy # failure in job https://hydra.nixos.org/build/233201658 at 2023-09-02
   - vector-heterogenous # failure in job https://hydra.nixos.org/build/233221627 at 2023-09-02
   - vector-random # failure in job https://hydra.nixos.org/build/233254910 at 2023-09-02
@@ -6240,7 +6213,6 @@ broken-packages:
   - wai-static-cache # failure in job https://hydra.nixos.org/build/233228597 at 2023-09-02
   - waitfree # failure in job https://hydra.nixos.org/build/233222583 at 2023-09-02
   - wai-throttler # failure in job https://hydra.nixos.org/build/233231002 at 2023-09-02
-  - wai-token-bucket-ratelimiter # failure in job https://hydra.nixos.org/build/236682758 at 2023-10-04
   - waitra # failure in job https://hydra.nixos.org/build/233222291 at 2023-09-02
   - wakame # failure in job https://hydra.nixos.org/build/233254673 at 2023-09-02
   - wallpaper # failure in job https://hydra.nixos.org/build/233219027 at 2023-09-02
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
index d4158e4e57e4..308995a32a8c 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
@@ -568,7 +568,6 @@ dont-distribute-packages:
  - aws-sdk-xml-unordered
  - aws-sign4
  - aws-sns
- - axel
  - axiom
  - azimuth-hs
  - aztecs-sdl-image
@@ -780,8 +779,6 @@ dont-distribute-packages:
  - cheapskate-terminal
  - check-pvp
  - chevalier-common
- - chiasma
- - chiasma-test
  - chitauri
  - choose-exe
  - chorale-geo
@@ -803,7 +800,6 @@ dont-distribute-packages:
  - claferIG
  - claferwiki
  - clash
- - clash-lib-hedgehog
  - classify-frog
  - classy-effects
  - classy-effects-th
@@ -865,7 +861,6 @@ dont-distribute-packages:
  - commsec
  - commsec-keyexchange
  - comonad-random
- - compaREST
  - compact-mutable
  - compdoc
  - compdoc-dhall-decoder
@@ -1130,7 +1125,6 @@ dont-distribute-packages:
  - editable
  - effect-monad
  - effective-aspects-mzv
- - eflint
  - ekg-carbon
  - elasticsearch-interchange
  - electrs-client
@@ -1304,11 +1298,6 @@ dont-distribute-packages:
  - freekick2
  - freelude
  - freer-converse
- - freer-simple-catching
- - freer-simple-http
- - freer-simple-profiling
- - freer-simple-random
- - freer-simple-time
  - frequent-substring
  - fresnel-fused-effects
  - friday-devil
@@ -1325,9 +1314,6 @@ dont-distribute-packages:
  - ftshell
  - funbot
  - funbot-git-hook
- - funcons-lambda-cbv-mp
- - funcons-simple
- - funcons-tools
  - function-combine
  - functor
  - functor-combo
@@ -1694,7 +1680,6 @@ dont-distribute-packages:
  - hedgehog-gen-json
  - hedis-pile
  - heist-aeson
- - helic
  - helics
  - helics-wai
  - helium
@@ -1896,7 +1881,6 @@ dont-distribute-packages:
  - hw-json-lens
  - hw-json-simple-cursor
  - hw-json-standard-cursor
- - hw-polysemy
  - hw-uri
  - hworker-ses
  - hwormhole
@@ -1950,7 +1934,6 @@ dont-distribute-packages:
  - imprevu-happstack
  - improve
  - inch
- - incipit
  - incremental-computing
  - incremental-maps
  - increments
@@ -2143,7 +2126,6 @@ dont-distribute-packages:
  - language-python-colour
  - language-qux
  - language-spelling
- - large-anon
  - lat
  - latex-formulae-hakyll
  - latex-formulae-pandoc
@@ -2186,7 +2168,6 @@ dont-distribute-packages:
  - libmolude
  - librarian
  - librato
- - libriscv
  - libxml-enumerator
  - lifted-base-tf
  - lightning-haskell
@@ -2398,8 +2379,6 @@ dont-distribute-packages:
  - mpretty
  - mprover
  - mps
- - mptcp-pm
- - mptcpanalyzer
  - msgpack-aeson
  - msgpack-arbitrary
  - msgpack-binary
@@ -2551,8 +2530,6 @@ dont-distribute-packages:
  - oculus
  - odd-jobs
  - off-simple
- - ogma-cli
- - ogma-core
  - ogma-language-fret-cs
  - ogma-language-fret-reqs
  - ois-input-manager
@@ -2570,12 +2547,6 @@ dont-distribute-packages:
  - openssh-github-keys
  - opentelemetry-lightstep
  - opentok
- - opentracing-http-client
- - opentracing-jaeger
- - opentracing-wai
- - opentracing-zipkin-common
- - opentracing-zipkin-v1
- - opentracing-zipkin-v2
  - optimal-blocks
  - optimusprime
  - optparse-enum
@@ -2704,25 +2675,17 @@ dont-distribute-packages:
  - polysemy-RandomFu
  - polysemy-account
  - polysemy-account-api
- - polysemy-chronos
- - polysemy-conc
  - polysemy-db
  - polysemy-extra
  - polysemy-fskvstore
  - polysemy-hasql
  - polysemy-hasql-test
- - polysemy-http
  - polysemy-kvstore-jsonfile
- - polysemy-log
- - polysemy-log-co
- - polysemy-log-di
  - polysemy-methodology
  - polysemy-methodology-co-log
  - polysemy-methodology-composite
  - polysemy-path
- - polysemy-resume
  - polysemy-scoped-fs
- - polysemy-time
  - polysemy-uncontrolled
  - polysemy-video
  - polysemy-vinyl
@@ -2766,7 +2729,6 @@ dont-distribute-packages:
  - practice-room
  - pred-trie
  - prednote-test
- - prelate
  - presto-hdbc
  - pretty-diff
  - preview
@@ -2887,7 +2849,6 @@ dont-distribute-packages:
  - rbr
  - rc
  - rdioh
- - rds-data
  - react-flux-servant
  - reactive
  - reactive-banana-sdl
@@ -3290,8 +3251,6 @@ dont-distribute-packages:
  - squeeze
  - srt-dhall
  - srt-formatting
- - srtree
- - srtree_2_0_0_4
  - sscgi
  - sshd-lint
  - sssp
@@ -3638,10 +3597,6 @@ dont-distribute-packages:
  - vinyl-operational
  - vision
  - visual-graphrewrite
- - vocoder
- - vocoder-audio
- - vocoder-conduit
- - vocoder-dunai
  - voicebase
  - vorbiscomment
  - vpq
@@ -3805,7 +3760,6 @@ dont-distribute-packages:
  - zasni-gerna
  - zeromq3-conduit
  - zeroth
- - zeugma
  - zifter-cabal
  - zifter-git
  - zifter-google-java-format
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 6246a0f5bc74..981763c47cf9 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -94013,7 +94013,6 @@ self: {
       ];
       description = "The Axel programming language";
       license = lib.licenses.bsd3;
-      hydraPlatforms = lib.platforms.none;
       mainProgram = "axel";
     }
   ) { };
@@ -101369,8 +101368,6 @@ self: {
       ];
       description = "A codec for beta code (http://en.wikipedia.org/wiki/Beta_Code).";
       license = lib.licenses.asl20;
-      hydraPlatforms = lib.platforms.none;
-      broken = true;
     }
   ) { };
 
@@ -111410,8 +111407,6 @@ self: {
       ];
       description = "Algebraic effects and named handlers in Bluefin";
       license = lib.licenses.mit;
-      hydraPlatforms = lib.platforms.none;
-      broken = true;
     }
   ) { };
 
@@ -119384,8 +119379,6 @@ self: {
       ];
       description = "Library for creating command-line interfaces (colors, menus, etc.)";
       license = lib.licenses.bsd2;
-      hydraPlatforms = lib.platforms.none;
-      broken = true;
     }
   ) { };
 
@@ -137126,7 +137119,6 @@ self: {
       ];
       description = "A tmux client for Polysemy";
       license = "BSD-2-Clause-Patent";
-      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -137197,7 +137189,6 @@ self: {
       ];
       description = "Testing tools for chiasma";
       license = "BSD-2-Clause-Patent";
-      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -140914,7 +140905,6 @@ self: {
       ];
       description = "Hedgehog Generators for clash-lib";
       license = lib.licenses.bsd2;
-      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -151143,7 +151133,6 @@ self: {
       ];
       description = "Compatibility checker for OpenAPI";
       license = lib.licenses.mit;
-      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -176392,9 +176381,7 @@ self: {
       ];
       description = "Embed files and other binary blobs inside executables without Template Haskell";
       license = lib.licenses.mit;
-      hydraPlatforms = lib.platforms.none;
       mainProgram = "embedtool";
-      broken = true;
     }
   ) { };
 
@@ -208324,7 +208311,6 @@ self: {
       ];
       description = "Simulation interpreter for FLINT policy descriptions";
       license = lib.licenses.bsd3;
-      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -222704,8 +222690,6 @@ self: {
       ];
       description = "A generic exploring interpreter for exploratory programming";
       license = lib.licenses.bsd3;
-      hydraPlatforms = lib.platforms.none;
-      broken = true;
     }
   ) { };
 
@@ -236921,8 +236905,6 @@ self: {
       testToolDepends = [ hspec-discover ];
       description = "Regulate input traffic from conduit Source with Control.FoldDebounce";
       license = lib.licenses.bsd3;
-      hydraPlatforms = lib.platforms.none;
-      broken = true;
     }
   ) { };
 
@@ -242493,9 +242475,7 @@ self: {
       ];
       description = "A friendly effect system for Haskell";
       license = lib.licenses.bsd3;
-      hydraPlatforms = lib.platforms.none;
       mainProgram = "freer-simple-examples";
-      broken = true;
     }
   ) { };
 
@@ -242521,7 +242501,6 @@ self: {
       ];
       description = "Checked runtime exceptions with freer-simple";
       license = lib.licenses.mit;
-      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -242562,7 +242541,6 @@ self: {
       ];
       description = "Make HTTP requests with freer-simple!";
       license = lib.licenses.mit;
-      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -242594,7 +242572,6 @@ self: {
       ];
       description = "Automatic profling of freer-simple programs";
       license = lib.licenses.mit;
-      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -242626,7 +242603,6 @@ self: {
       ];
       description = "Random number generators using freer-simple";
       license = lib.licenses.mit;
-      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -242655,7 +242631,6 @@ self: {
       ];
       description = "freer-simple interface to IO based time functions";
       license = lib.licenses.mit;
-      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -244992,7 +244967,6 @@ self: {
       ];
       description = "call-by-value lambda-calculus with meta-programming";
       license = lib.licenses.bsd3;
-      hydraPlatforms = lib.platforms.none;
       mainProgram = "lambda-cbv";
     }
   ) { };
@@ -245019,7 +244993,6 @@ self: {
       ];
       description = "A modular interpreter for executing SIMPLE funcons";
       license = lib.licenses.mit;
-      hydraPlatforms = lib.platforms.none;
       mainProgram = "runfct-SIMPLE";
     }
   ) { };
@@ -245086,7 +245059,6 @@ self: {
       ];
       description = "A modular interpreter for executing funcons";
       license = lib.licenses.mit;
-      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -261245,8 +261217,6 @@ self: {
       libraryPkgconfigDepends = [ clutter ];
       description = "clutter GObject bindings";
       license = lib.licenses.lgpl21Only;
-      hydraPlatforms = lib.platforms.none;
-      broken = true;
     }
   ) { inherit (pkgs) clutter; };
 
@@ -316109,8 +316079,6 @@ self: {
       ];
       description = "Use 'fakedata' with 'hedgehog'";
       license = lib.licenses.bsd3;
-      hydraPlatforms = lib.platforms.none;
-      broken = true;
     }
   ) { };
 
@@ -317706,7 +317674,6 @@ self: {
       ];
       description = "Clipboard Manager";
       license = "BSD-2-Clause-Patent";
-      hydraPlatforms = lib.platforms.none;
       mainProgram = "hel";
     }
   ) { };
@@ -337783,8 +337750,6 @@ self: {
       ];
       description = "hOpenPGP-based command-line tools";
       license = lib.licenses.agpl3Plus;
-      hydraPlatforms = lib.platforms.none;
-      broken = true;
     }
   ) { };
 
@@ -364544,7 +364509,6 @@ self: {
       doHaddock = false;
       description = "Opinionated polysemy library";
       license = lib.licenses.asl20;
-      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -365141,8 +365105,6 @@ self: {
       ];
       description = "Primitive functions and data types";
       license = lib.licenses.bsd3;
-      hydraPlatforms = lib.platforms.none;
-      broken = true;
     }
   ) { };
 
@@ -373629,7 +373591,6 @@ self: {
       ];
       description = "A Prelude for Polysemy";
       license = "BSD-2-Clause-Patent";
-      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -375947,8 +375908,6 @@ self: {
       description = "Inline some Assembly in ur Haskell!";
       license = lib.licenses.bsd3;
       platforms = lib.platforms.x86;
-      hydraPlatforms = lib.platforms.none;
-      broken = true;
     }
   ) { };
 
@@ -406574,7 +406533,6 @@ self: {
       ];
       description = "Scalable anonymous records";
       license = lib.licenses.bsd3;
-      hydraPlatforms = lib.platforms.none;
       mainProgram = "large-anon-testsuite-fourmolu-preprocessor";
     }
   ) { };
@@ -414319,7 +414277,6 @@ self: {
       doHaddock = false;
       description = "A versatile, flexible and executable formal model for the RISC-V architecture";
       license = lib.licenses.mit;
-      hydraPlatforms = lib.platforms.none;
       mainProgram = "riscv-tiny";
     }
   ) { };
@@ -419640,8 +419597,6 @@ self: {
       ];
       description = "List shuffling and sampling";
       license = lib.licenses.bsd3;
-      hydraPlatforms = lib.platforms.none;
-      broken = true;
     }
   ) { };
 
@@ -448105,8 +448060,6 @@ self: {
       ];
       description = "Mock time in tests";
       license = lib.licenses.bsd3;
-      hydraPlatforms = lib.platforms.none;
-      broken = true;
     }
   ) { };
 
@@ -450940,8 +450893,6 @@ self: {
       ];
       description = "syslog output for monad-logger";
       license = lib.licenses.mit;
-      hydraPlatforms = lib.platforms.none;
-      broken = true;
     }
   ) { };
 
@@ -454476,8 +454427,6 @@ self: {
       testToolDepends = [ hspec-discover ];
       description = "A datagrid widget for the Monomer library";
       license = lib.licenses.mit;
-      hydraPlatforms = lib.platforms.none;
-      broken = true;
     }
   ) { };
 
@@ -457697,7 +457646,6 @@ self: {
       description = "A Multipath TCP path manager";
       license = lib.licenses.gpl3Only;
       badPlatforms = lib.platforms.darwin;
-      hydraPlatforms = lib.platforms.none;
       mainProgram = "mptcp-pm";
     }
   ) { };
@@ -457875,7 +457823,6 @@ self: {
       ];
       description = "A Multipath TCP analyzer";
       license = lib.licenses.gpl3Only;
-      hydraPlatforms = lib.platforms.none;
       mainProgram = "mptcpanalyzer";
     }
   ) { };
@@ -483022,7 +482969,6 @@ self: {
       ];
       description = "Ogma: Helper tool to interoperate between Copilot and other languages";
       license = "unknown";
-      hydraPlatforms = lib.platforms.none;
       mainProgram = "ogma";
     }
   ) { };
@@ -483096,7 +483042,6 @@ self: {
       ];
       description = "Ogma: Helper tool to interoperate between Copilot and other languages";
       license = "unknown";
-      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -483180,8 +483125,6 @@ self: {
       ];
       description = "Ogma: Runtime Monitor translator: C Language Frontend";
       license = "unknown";
-      hydraPlatforms = lib.platforms.none;
-      broken = true;
     }
   ) { };
 
@@ -483367,8 +483310,6 @@ self: {
       ];
       description = "Ogma: Runtime Monitor translator: JSON Frontend";
       license = "unknown";
-      hydraPlatforms = lib.platforms.none;
-      broken = true;
     }
   ) { };
 
@@ -483455,8 +483396,6 @@ self: {
       ];
       description = "Ogma: Runtime Monitor translator: SMV Language Frontend";
       license = "unknown";
-      hydraPlatforms = lib.platforms.none;
-      broken = true;
     }
   ) { };
 
@@ -488792,8 +488731,6 @@ self: {
       ];
       description = "OpenTracing for Haskell";
       license = lib.licenses.asl20;
-      hydraPlatforms = lib.platforms.none;
-      broken = true;
     }
   ) { };
 
@@ -488821,7 +488758,6 @@ self: {
       ];
       description = "OpenTracing instrumentation of http-client";
       license = lib.licenses.asl20;
-      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -488871,7 +488807,6 @@ self: {
       ];
       description = "Jaeger backend for OpenTracing";
       license = lib.licenses.asl20;
-      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -488897,7 +488832,6 @@ self: {
       ];
       description = "Middleware adding OpenTracing tracing for WAI applications";
       license = lib.licenses.asl20;
-      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -488921,7 +488855,6 @@ self: {
       ];
       description = "Zipkin OpenTracing Backend Commons";
       license = lib.licenses.asl20;
-      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -488969,7 +488902,6 @@ self: {
       ];
       description = "Zipkin V1 backend for OpenTracing";
       license = lib.licenses.asl20;
-      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -489007,7 +488939,6 @@ self: {
       ];
       description = "Zipkin V2 backend for OpenTracing";
       license = lib.licenses.asl20;
-      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -521239,7 +521170,6 @@ self: {
       ];
       description = "A Polysemy effect for Chronos";
       license = "BSD-2-Clause-Patent";
-      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -521295,7 +521225,6 @@ self: {
       ];
       description = "Polysemy effects for concurrency";
       license = "BSD-2-Clause-Patent";
-      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -521613,7 +521542,6 @@ self: {
       ];
       description = "Polysemy effects for HTTP clients";
       license = "BSD-2-Clause-Patent";
-      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -521771,7 +521699,6 @@ self: {
       ];
       description = "Polysemy effects for logging";
       license = "BSD-2-Clause-Patent";
-      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -521822,7 +521749,6 @@ self: {
       ];
       description = "Colog adapters for polysemy-log";
       license = "BSD-2-Clause-Patent";
-      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -521865,7 +521791,6 @@ self: {
       ];
       description = "Di adapters for polysemy-log";
       license = "BSD-2-Clause-Patent";
-      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -522199,8 +522124,6 @@ self: {
       ];
       description = "Polysemy effects for system processes";
       license = "BSD-2-Clause-Patent";
-      hydraPlatforms = lib.platforms.none;
-      broken = true;
     }
   ) { };
 
@@ -522306,7 +522229,6 @@ self: {
       ];
       description = "Polysemy error tracking";
       license = "BSD-2-Clause-Patent";
-      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -522448,8 +522370,6 @@ self: {
       ];
       description = "Polysemy effects for testing";
       license = "BSD-2-Clause-Patent";
-      hydraPlatforms = lib.platforms.none;
-      broken = true;
     }
   ) { };
 
@@ -522486,7 +522406,6 @@ self: {
       ];
       description = "A Polysemy effect for time";
       license = "BSD-2-Clause-Patent";
-      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -530235,7 +530154,6 @@ self: {
       ];
       description = "A Prelude";
       license = "BSD-2-Clause-Patent";
-      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -552623,7 +552541,6 @@ self: {
       doHaddock = false;
       description = "Codecs for use with AWS rds-data";
       license = lib.licenses.bsd3;
-      hydraPlatforms = lib.platforms.none;
       mainProgram = "rds-data";
     }
   ) { };
@@ -579333,8 +579250,6 @@ self: {
       ];
       description = "SAT encoding monad";
       license = lib.licenses.gpl2Only;
-      hydraPlatforms = lib.platforms.none;
-      broken = true;
     }
   ) { };
 
@@ -609972,8 +609887,6 @@ self: {
       testToolDepends = [ hspec-discover ];
       description = "Bindings for the Slack web API";
       license = lib.licenses.mit;
-      hydraPlatforms = lib.platforms.none;
-      broken = true;
     }
   ) { };
 
@@ -616909,8 +616822,6 @@ self: {
       ];
       description = "Unix domain sockets";
       license = lib.licenses.mit;
-      hydraPlatforms = lib.platforms.none;
-      broken = true;
     }
   ) { };
 
@@ -623771,7 +623682,6 @@ self: {
       ];
       description = "A general library to work with Symbolic Regression expression trees";
       license = lib.licenses.bsd3;
-      hydraPlatforms = lib.platforms.none;
     }
   ) { inherit (pkgs) nlopt; };
 
@@ -683412,8 +683322,6 @@ self: {
       ];
       description = "Plugin to faciliate type-level let";
       license = lib.licenses.bsd3;
-      hydraPlatforms = lib.platforms.none;
-      broken = true;
     }
   ) { };
 
@@ -697806,8 +697714,6 @@ self: {
       ];
       description = "A binding to the fftw library for one-dimensional vectors";
       license = lib.licenses.bsd3;
-      hydraPlatforms = lib.platforms.none;
-      broken = true;
     }
   ) { inherit (pkgs) fftw; };
 
@@ -701218,7 +701124,6 @@ self: {
       ];
       description = "Phase vocoder";
       license = lib.licenses.bsd2;
-      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -701254,7 +701159,6 @@ self: {
       ];
       description = "Phase vocoder for conduit-audio";
       license = lib.licenses.bsd2;
-      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -701302,7 +701206,6 @@ self: {
       ];
       description = "Phase vocoder for Conduit";
       license = lib.licenses.bsd2;
-      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -701350,7 +701253,6 @@ self: {
       ];
       description = "Phase vocoder for Dunai and Rhine";
       license = lib.licenses.bsd2;
-      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -707228,8 +707130,6 @@ self: {
       ];
       description = "A request rate limiting middleware using token buckets";
       license = lib.licenses.asl20;
-      hydraPlatforms = lib.platforms.none;
-      broken = true;
     }
   ) { };
 
@@ -738014,7 +737914,6 @@ self: {
       ];
       description = "Polysemy effects for testing";
       license = "BSD-2-Clause-Patent";
-      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
