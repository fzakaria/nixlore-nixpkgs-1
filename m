From: "Armando Ramirez" <armando.m.ramirez@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] haskell-modules/make-package-set.nix: allow filtering source in callCabal2nix
Date: Sat, 30 Mar 2024 23:06:03 +0000
Message-ID: <300340.patch.e0c179ab32af@nixpkgs.nixlore.dev>
In-Reply-To: <300340@nixpkgs.nixlore.dev>
References: <300340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300340/commits/e0c179ab32af6c891ede500c08629a84f360e7ec
X-GitHub-Login: eldritch-cookie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/make-package-set.nix          | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/haskell-modules/make-package-set.nix b/pkgs/development/haskell-modules/make-package-set.nix
index 52d0af869cec..b5ad34c97125 100644
--- a/pkgs/development/haskell-modules/make-package-set.nix
+++ b/pkgs/development/haskell-modules/make-package-set.nix
@@ -211,16 +211,21 @@ in package-set { inherit pkgs lib callPackage; } self // {
       }) firstRevision;
 
     # Creates a Haskell package from a source package by calling cabal2nix on the source.
-    callCabal2nixWithOptions = name: src: extraCabal2nixOptions: args:
+    callCabal2nixWithOptions = name: src: opts: args:
       let
-        filter = path: type:
+        checkOpts = x@{extraCabal2nixOptions ? "", srcModifier ? null}: { inherit extraCabal2nixOptions srcModifier; };
+        checkedOpts = if builtins.isString opts then checkOpts { extraCabal2nixOptions = opts; } else checkOpts opts;
+        extraCabal2nixOptions = checkedOpts.extraCabal2nixOptions;
+        srcModifier = checkedOpts.srcModifier;
+        defaultFilter = path: type:
                    pkgs.lib.hasSuffix ".cabal" path ||
                    baseNameOf path == "package.yaml";
+        defaultSrc = if pkgs.lib.canCleanSource src
+                  then pkgs.lib.cleanSourceWith { inherit src; filter = defaultFilter; }
+                else src;
         expr = self.haskellSrc2nix {
           inherit name extraCabal2nixOptions;
-          src = if pkgs.lib.canCleanSource src
-                  then pkgs.lib.cleanSourceWith { inherit src filter; }
-                else src;
+          src = if srcModifier == null then defaultSrc else srcModifier src;
         };
       in overrideCabal (orig: {
            inherit src;
