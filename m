From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] haskell-modules/configuration-hackage2nix: remove some extra-packages
Date: Sun, 06 Apr 2025 16:02:44 +0000
Message-ID: <396589.patch.1c455b6a3af2@nixpkgs.nixlore.dev>
In-Reply-To: <396589@nixpkgs.nixlore.dev>
References: <396589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396589/commits/1c455b6a3af29f72b11151a2f94388a76029f6e8
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's hard to tell exactly from the "==" constraint, but I *assume* those
were meant as ">=", because GHC 9.8 / 9.10 were not the default at this
time. Since all of them are currently with this exact version in
stackage.yaml, we should be good to remove them.
---
 .../haskell-modules/configuration-hackage2nix/main.yaml       | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
index ed058b08aa6f..55a7cdc3430b 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
@@ -81,7 +81,6 @@ extra-packages:
   - ghc-tags == 1.7.*                   # 2023-02-18: preserve for ghc-lib == 9.6.*
   - ghc-tags == 1.8.*                   # 2023-02-18: preserve for ghc-lib == 9.8.*
   - happy == 1.19.12                    # for ghcjs
-  - hashable == 1.4.7.0                 # allows GHC 9.10
   - hasql < 1.7                         # 2025-01-19: Needed for building postgrest
   - hasql-dynamic-statements < 0.3.1.6  # 2025-01-19: Needed for building postgrest
   - hasql-implicits < 0.2               # 2025-01-19: Needed for building postgrest
@@ -108,13 +107,10 @@ extra-packages:
   - primitive-unlifted == 0.1.3.1       # 2024-03-16: Needed for hls on ghc 9.2
   - retrie < 1.2.0.0                    # 2022-12-30: required for hls on ghc < 9.2
   - shake-cabal < 0.2.2.3               # 2023-07-01: last version to support Cabal 3.6.*
-  - singletons-base == 3.3              # 2024-06-28: preserve for GHC 9.8
-  - singletons-th == 3.3                # 2024-06-28: preserve for GHC 9.8
   - stylish-haskell == 0.14.4.0         # 2022-09-19: needed for hls on ghc 9.2
   - tar == 0.6.0.0                      # 2025-02-08: last version to not require os-string (which can't be buil with GHC < 9.2)
   - text == 2.0.2                       # 2023-09-14: Needed for elm (which is currently on ghc-8.10)
   - text-metrics < 0.3.3                # 2025-02-08: >= 0.3.3 uses GHC2021
-  - th-desugar == 1.16                  # 2024-06-28: preserve for GHC 9.8
   - versions < 6                        # 2024-04-22: required by spago-0.21
   - weeder == 2.2.*                     # 2022-02-21: preserve for GHC 8.10.7
   - weeder == 2.3.*                     # 2022-05-31: preserve for GHC 9.0.2
