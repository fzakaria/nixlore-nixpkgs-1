From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/54] haskell-modules/configuration-hackage2nix: set up keep-sorted for main.yaml
Date: Mon, 05 May 2025 12:40:29 +0000
Message-ID: <404362.patch.4eaa7b86cb06@nixpkgs.nixlore.dev>
In-Reply-To: <404362@nixpkgs.nixlore.dev>
References: <404362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404362/commits/4eaa7b86cb0684ede7554cff54cb02f51fd305ba
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have keep-sorted as a CI job for a while, so we can make use of it.
---
 .../haskell-modules/configuration-hackage2nix/main.yaml   | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
index 280ce2eb6039..4792b0a7c299 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
@@ -23,6 +23,7 @@
 # WARNING: We import a list of default-package-overrides from stackage which is
 # tracked in stackage.yaml. Adding conflicting overrides with stackage here will
 # not work.
+# keep-sorted start skip_lines=1 case=no numeric=yes
 default-package-overrides:
   # 2021-11-09: ghc-bignum is bundled starting with 9.0.1; only 1.0 builds with GHCs prior to 9.2.1
   - ghc-bignum == 1.0
@@ -36,7 +37,9 @@ default-package-overrides:
   - htree < 0.2.0.0
   # 2025-01-17: need to match stackage version of hosc
   - hsc3 < 0.21
+# keep-sorted end
 
+# keep-sorted start skip_lines=1 case=no numeric=yes
 extra-packages:
   - Cabal == 3.2.*                      # Used for packages needing newer Cabal on ghc 8.6 and 8.8
   - Cabal == 3.10.*
@@ -119,7 +122,9 @@ extra-packages:
   - weeder == 2.2.*                     # 2022-02-21: preserve for GHC 8.10.7
   - weeder == 2.3.*                     # 2022-05-31: preserve for GHC 9.0.2
   - weeder == 2.4.*                     # 2023-02-02: preserve for GHC 9.2.*
+# keep-sorted end
 
+# keep-sorted start skip_lines=1 case=no
 package-maintainers:
   abbradar:
     - Agda
@@ -668,7 +673,9 @@ package-maintainers:
   wolfgangwalther:
     - postgres-websockets
     - postgrest
+# keep-sorted end
 
+# keep-sorted start skip_lines=1 case=no
 unsupported-platforms:
   Allure:                                       [ platforms.darwin ]
   bdcs-api:                                     [ platforms.darwin ]
@@ -871,6 +878,7 @@ supported-platforms:
   Win32-services-wrapper:                       [ platforms.windows ]
   XInput:                                       [ platforms.windows ]
   yesod-auth-simple:                            [ platforms.x86 ] # requires scrypt which only supports x86
+# keep-sorted end
 
 dont-distribute-packages:
   # Depends on shine, which is a ghcjs project.
