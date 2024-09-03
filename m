From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 55/85] haskell.compiler.ghc96*: use patch for unlit workaround
Date: Tue, 03 Sep 2024 15:11:59 +0000
Message-ID: <339272.patch.6c00c676f1cf@nixpkgs.nixlore.dev>
In-Reply-To: <339272@nixpkgs.nixlore.dev>
References: <339272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339272/commits/6c00c676f1cf0aa0aedd3c77e77d93b4c912356a
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's a bit cleaner and more robust in case this will be backported to
9.6.7 (should it happen).
---
 .../development/compilers/ghc/common-hadrian.nix | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/compilers/ghc/common-hadrian.nix b/pkgs/development/compilers/ghc/common-hadrian.nix
index f9c81dd4b203..eba0761334d2 100644
--- a/pkgs/development/compilers/ghc/common-hadrian.nix
+++ b/pkgs/development/compilers/ghc/common-hadrian.nix
@@ -184,6 +184,15 @@
             hash = "sha256-MpvTmFFsNiPDoOp9BhZyWeapeibQ77zgEV+xzZ1UAXs=";
           })
         ]
+        ++ lib.optionals (lib.versionAtLeast version "9.6" && lib.versionOlder version "9.8") [
+          # Fix unlit being installed under a different name than is used in the
+          # settings file: https://gitlab.haskell.org/ghc/ghc/-/issues/23317
+          (fetchpatch {
+            name = "ghc-9.6-fix-unlit-path.patch";
+            url = "https://gitlab.haskell.org/ghc/ghc/-/commit/8fde4ac84ec7b1ead238cb158bbef48555d12af9.patch";
+            hash = "sha256-3+CyRBpebEZi8YpS22SsdGQHqi0drR7cCKPtKbR3zyE=";
+          })
+        ]
         ++ lib.optionals (stdenv.targetPlatform.isDarwin && stdenv.targetPlatform.isAarch64) [
           # Prevent the paths module from emitting symbols that we don't use
           # when building with separate outputs.
@@ -656,13 +665,6 @@ stdenv.mkDerivation ({
         else "${llvmPackages.clang}/bin/${llvmPackages.clang.targetPrefix}clang"
       }"
   ''
-  # Work around a GHC bug which causes unlit to be installed under a different
-  # name than is used in the settings file.
-  # https://gitlab.haskell.org/ghc/ghc/-/issues/23317
-  + lib.optionalString (lib.versionOlder version "9.8") ''
-    ghc-settings-edit "$settingsFile" \
-      "unlit command" "\$topdir/bin/${targetPrefix}unlit"
-  ''
   + ''
 
     # Install the bash completion file.
