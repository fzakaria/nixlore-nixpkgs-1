From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] haskell-modules/configuration-hackage2nix: sort extra-packages
Date: Sun, 06 Apr 2025 16:02:39 +0000
Message-ID: <396589.patch.2296b621419c@nixpkgs.nixlore.dev>
In-Reply-To: <396589@nixpkgs.nixlore.dev>
References: <396589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396589/commits/2296b621419cefd63ca07f6628b5557d782cf311
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../configuration-hackage2nix/main.yaml       | 72 +++++++++----------
 1 file changed, 36 insertions(+), 36 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
index 4944e0d982c5..aaceb2f80ab7 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
@@ -47,16 +47,26 @@ default-package-overrides:
 
 extra-packages:
   - Cabal == 3.2.*                      # Used for packages needing newer Cabal on ghc 8.6 and 8.8
+  - Cabal == 3.10.*
+  - Cabal == 3.12.*                     # version required for cabal-install and other packages
   - Cabal-syntax == 3.6.*               # Dummy package that ensures packages depending on Cabal-syntax can work for Cabal < 3.8
   - Cabal-syntax == 3.8.*               # version required for ormolu and fourmolu on ghc 9.0
   - Cabal-syntax == 3.10.*
-  - Cabal == 3.10.*
-  - Cabal == 3.12.*                     # version required for cabal-install and other packages
   - Cabal-syntax == 3.12.*              # version required for cabal-install and other packages
+  - ShellCheck == 0.9.0                 # 2024-03-21: pinned by haskell-ci
   - aeson < 2                           # required by pantry-0.5.2
+  - algebraic-graphs < 0.7              # 2023-08-14: Needed for building weeder < 2.6.0
+  - ansi-terminal < 1.1                 # 2025-02-27: required for ghcjs
+  - ansi-terminal-types == 0.11.5       # 2025-02-27: required for ghcjs
+  - ansi-wl-pprint >= 0.6 && < 0.7      # 2024-03-23: required for ghcjs
   - apply-refact == 0.9.*               # 2022-12-12: needed for GHC < 9.2
   - apply-refact == 0.11.*              # 2023-02-02: needed for hls-hlint-plugin on GHC 9.2
   - attoparsec == 0.13.*                # 2022-02-23: Needed to compile elm for now
+  - extensions == 0.1.0.2               # 2024-10-20: for GHC 9.10/Cabal 3.12
+  - fourmolu == 0.14.0.0                # 2023-11-13: for ghc-lib-parser 9.6 compat
+  - fourmolu == 0.17.0.0                # 2025-01-27: for ghc 9.10 compat
+  - fsnotify < 0.4                      # 2024-04-22: required by spago-0.21
+  - fuzzyset == 0.2.4                   # 2023-12-20: Needed for building postgrest > 10
   - ghc-api-compat == 8.10.7            # 2022-02-17: preserve for GHC 8.10.7
   - ghc-exactprint == 0.6.*             # 2022-12-12: needed for GHC < 9.2
   - ghc-exactprint == 1.5.*             # 2023-03-30: needed for GHC == 9.2
@@ -66,18 +76,26 @@ extra-packages:
   - ghc-exactprint == 1.9.*             # 2024-08-27: needed for GHC == 9.10
   - ghc-lib == 9.2.*                    # 2022-02-17: preserve for GHC 8.10, 9.0
   - ghc-lib == 9.8.*                    # 2024-05-19: preserve for GHC 9.8
+  - ghc-lib == 9.10.*                   # 2024-12-30: preserve for GHC 9.10/ghc-tags 1.9
   - ghc-lib-parser == 9.2.*             # 2022-02-17: preserve for GHC 8.10, 9.0
   - ghc-lib-parser == 9.8.*             # 2024-05-19: preserve for GHC 9.8
-  - ghc-lib == 9.10.*                   # 2024-12-30: preserve for GHC 9.10/ghc-tags 1.9
   - ghc-lib-parser == 9.10.*            # 2024-12-26: preserve for GHC 9.10
-  - ghc-lib-parser-ex == 9.10.*         # 2024-12-26: preserve for 9.10 HLS
   - ghc-lib-parser-ex == 9.2.*          # 2022-07-13: preserve for GHC 8.10, 9.0
   - ghc-lib-parser-ex == 9.8.*          # 2024-05-19: preserve for GHC 9.8
+  - ghc-lib-parser-ex == 9.10.*         # 2024-12-26: preserve for 9.10 HLS
+  - ghc-source-gen < 0.4.6.0            # 2024-12-31: support GHC < 9.0
+  - ghc-tags == 1.5.*                   # 2023-02-18: preserve for ghc-lib == 9.2.*
+  - ghc-tags == 1.6.*                   # 2023-02-18: preserve for ghc-lib == 9.4.*
+  - ghc-tags == 1.7.*                   # 2023-02-18: preserve for ghc-lib == 9.6.*
+  - ghc-tags == 1.8.*                   # 2023-02-18: preserve for ghc-lib == 9.8.*
   - happy == 1.19.12                    # for ghcjs
   - hashable == 1.4.7.0                 # allows GHC 9.10
-  - ansi-wl-pprint >= 0.6 && < 0.7      # 2024-03-23: required for ghcjs
-  - ansi-terminal < 1.1                 # 2025-02-27: required for ghcjs
-  - ansi-terminal-types == 0.11.5       # 2025-02-27: required for ghcjs
+  - hasql < 1.7                         # 2025-01-19: Needed for building postgrest
+  - hasql-dynamic-statements < 0.3.1.6  # 2025-01-19: Needed for building postgrest
+  - hasql-implicits < 0.2               # 2025-01-19: Needed for building postgrest
+  - hasql-notifications < 0.2.3         # 2025-01-19: Needed for building postgrest
+  - hasql-pool < 1.1                    # 2025-01-19: Needed for building postgrest
+  - hasql-transaction < 1.1.1           # 2025-01-19: Needed for building postgrest
   - hlint == 3.4.1                      # 2022-09-21: needed for hls with ghc-lib-parser 9.2
   - hnix-store-core < 0.7               # 2023-12-11: required by hnix-store-remote 0.6
   - hspec < 2.8                         # 2022-04-07: Needed for tasty-hspec 1.1.6
@@ -86,47 +104,29 @@ extra-packages:
   - hspec-megaparsec == 2.2.0           # 2023-11-18: Latest version compatible with ghc 9.0, needed for HLS
   - hspec-meta < 2.8                    # 2022-12-07: Needed for elmPackages.elm / hspec-discover
   - language-javascript == 0.7.0.0      # required by purescript
+  - lsp < 2.5                           # 2024-07-08: need for koka
   - lsp == 2.1.*                        # 2024-02-28: need for dhall-lsp-server
   - lsp-types == 2.1.*                  # 2024-02-28: need for dhall-lsp-server and koka
-  - lsp < 2.5                           # 2024-07-08: need for koka
+  - network-run == 0.4.0                # 2024-10-20: for GHC 9.10/network == 3.1.*
   - optparse-applicative < 0.16         # needed for niv-0.2.19
-  - fourmolu == 0.14.0.0                # 2023-11-13: for ghc-lib-parser 9.6 compat
-  - fourmolu == 0.17.0.0                # 2025-01-27: for ghc 9.10 compat
   - ormolu == 0.5.2.0                   # 2023-08-08: for hls on ghc 9.0 and 9.2
   - ormolu == 0.7.2.0                   # 2023-11-13: for ghc-lib-parser 9.6 compat
   - ormolu == 0.7.7.0                   # 2025-01-27: for ghc 9.10 compat
+  - postgresql-binary < 0.14            # 2025-01-19: Needed for building postgrest
   - primitive-unlifted == 0.1.3.1       # 2024-03-16: Needed for hls on ghc 9.2
-  - stylish-haskell == 0.14.4.0         # 2022-09-19: needed for hls on ghc 9.2
-  - text == 2.0.2                       # 2023-09-14: Needed for elm (which is currently on ghc-8.10)
-  - weeder == 2.2.*                     # 2022-02-21: preserve for GHC 8.10.7
-  - weeder == 2.3.*                     # 2022-05-31: preserve for GHC 9.0.2
-  - weeder == 2.4.*                     # 2023-02-02: preserve for GHC 9.2.*
   - retrie < 1.2.0.0                    # 2022-12-30: required for hls on ghc < 9.2
-  - ghc-tags == 1.5.*                   # 2023-02-18: preserve for ghc-lib == 9.2.*
-  - ghc-tags == 1.6.*                   # 2023-02-18: preserve for ghc-lib == 9.4.*
-  - ghc-tags == 1.7.*                   # 2023-02-18: preserve for ghc-lib == 9.6.*
-  - ghc-tags == 1.8.*                   # 2023-02-18: preserve for ghc-lib == 9.8.*
   - shake-cabal < 0.2.2.3               # 2023-07-01: last version to support Cabal 3.6.*
-  - algebraic-graphs < 0.7              # 2023-08-14: Needed for building weeder < 2.6.0
-  - fuzzyset == 0.2.4                   # 2023-12-20: Needed for building postgrest > 10
-  - postgresql-binary < 0.14            # 2025-01-19: Needed for building postgrest
-  - hasql < 1.7                         # 2025-01-19: Needed for building postgrest
-  - hasql-dynamic-statements < 0.3.1.6  # 2025-01-19: Needed for building postgrest
-  - hasql-implicits < 0.2               # 2025-01-19: Needed for building postgrest
-  - hasql-notifications < 0.2.3         # 2025-01-19: Needed for building postgrest
-  - hasql-pool < 1.1                    # 2025-01-19: Needed for building postgrest
-  - hasql-transaction < 1.1.1           # 2025-01-19: Needed for building postgrest
-  - ShellCheck == 0.9.0                 # 2024-03-21: pinned by haskell-ci
-  - versions < 6                        # 2024-04-22: required by spago-0.21
-  - fsnotify < 0.4                      # 2024-04-22: required by spago-0.21
-  - th-desugar == 1.16                  # 2024-06-28: preserve for GHC 9.8
-  - singletons-th == 3.3                # 2024-06-28: preserve for GHC 9.8
   - singletons-base == 3.3              # 2024-06-28: preserve for GHC 9.8
-  - extensions == 0.1.0.2               # 2024-10-20: for GHC 9.10/Cabal 3.12
-  - network-run == 0.4.0                # 2024-10-20: for GHC 9.10/network == 3.1.*
-  - ghc-source-gen < 0.4.6.0            # 2024-12-31: support GHC < 9.0
+  - singletons-th == 3.3                # 2024-06-28: preserve for GHC 9.8
+  - stylish-haskell == 0.14.4.0         # 2022-09-19: needed for hls on ghc 9.2
   - tar == 0.6.0.0                      # 2025-02-08: last version to not require os-string (which can't be buil with GHC < 9.2)
+  - text == 2.0.2                       # 2023-09-14: Needed for elm (which is currently on ghc-8.10)
   - text-metrics < 0.3.3                # 2025-02-08: >= 0.3.3 uses GHC2021
+  - th-desugar == 1.16                  # 2024-06-28: preserve for GHC 9.8
+  - versions < 6                        # 2024-04-22: required by spago-0.21
+  - weeder == 2.2.*                     # 2022-02-21: preserve for GHC 8.10.7
+  - weeder == 2.3.*                     # 2022-05-31: preserve for GHC 9.0.2
+  - weeder == 2.4.*                     # 2023-02-02: preserve for GHC 9.2.*
 
 package-maintainers:
   abbradar:
