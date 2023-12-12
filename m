From: "Isidor Zeuner" <nix@quidecco.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] haskellPackages: allow packages to define required process environment variables
Date: Tue, 12 Dec 2023 12:17:00 +0000
Message-ID: <273757.patch.410e500eeeee@nixpkgs.nixlore.dev>
In-Reply-To: <273757@nixpkgs.nixlore.dev>
References: <273757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273757/commits/410e500eeeee80908b49744674f67807e5ff72d2
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/generic-builder.nix     | 7 +++++++
 .../haskell-modules/with-packages-wrapper.nix            | 9 +++++++++
 2 files changed, 16 insertions(+)

diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
index 1819b29da460..666e0783fffa 100644
--- a/pkgs/development/haskell-modules/generic-builder.nix
+++ b/pkgs/development/haskell-modules/generic-builder.nix
@@ -114,6 +114,7 @@ in
   # of `meta.pkgConfigModules`. This option defaults to false for now, since
   # this metadata is far from complete in nixpkgs.
   __onlyPropagateKnownPkgConfigModules ? false
+, processEnvVars ? []
 } @ args:
 
 assert editedCabalFile != null -> revision != null;
@@ -774,6 +775,12 @@ stdenv.mkDerivation ({
 
     env = envFunc { };
 
+    processEnv = processEnvVars
+      ++ lib.concatMap (dep:
+                         if (dep == null)
+                           then []
+                           else dep.passthru.processEnv or [])
+                       libraryHaskellDepends;
   };
 
   meta = { inherit homepage license platforms; }
diff --git a/pkgs/development/haskell-modules/with-packages-wrapper.nix b/pkgs/development/haskell-modules/with-packages-wrapper.nix
index 03f59302a0d3..ceaef3b4c91b 100644
--- a/pkgs/development/haskell-modules/with-packages-wrapper.nix
+++ b/pkgs/development/haskell-modules/with-packages-wrapper.nix
@@ -74,6 +74,11 @@ let
   llvm          = lib.makeBinPath
                   ([ llvmPackages.llvm ]
                    ++ lib.optional stdenv.targetPlatform.isDarwin llvmPackages.clang);
+  getShellEnv   = pkg:
+                    if pkg == null
+                      then []
+                      else pkg.passthru.processEnv or [];
+  shellEnv      = lib.concatMap getShellEnv packages;
 in
 
 assert ghcLibdir != null -> (ghc.isGhcjs or false);
@@ -103,6 +108,10 @@ symlinkJoin {
           ${lib.optionalString (ghc.isGhcjs or false)
             ''--set NODE_PATH "${ghc.socket-io}/lib/node_modules"''
           } \
+          ${lib.concatMapStringsSep " "
+            (entry: ''--set "${entry.key}" "${entry.value}"'')
+            shellEnv
+          } \
           ${lib.optionalString useLLVM ''--prefix "PATH" ":" "${llvm}"''}
       fi
     done
