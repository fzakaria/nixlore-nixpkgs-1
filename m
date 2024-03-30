From: "Eldritch Cookie" <eldritch.cookie@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] haskell-modules/make-package-set.nix: modify callCabal2nix to accept attrset or string as options
Date: Sat, 30 Mar 2024 23:06:04 +0000
Message-ID: <300340.patch.b22f703a1231@nixpkgs.nixlore.dev>
In-Reply-To: <300340@nixpkgs.nixlore.dev>
References: <300340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300340/commits/b22f703a1231231b4498e456b7dd5721ba15c5e1
X-GitHub-Login: eldritch-cookie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/make-package-set.nix        | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/haskell-modules/make-package-set.nix b/pkgs/development/haskell-modules/make-package-set.nix
index b5ad34c97125..77e4a3f06127 100644
--- a/pkgs/development/haskell-modules/make-package-set.nix
+++ b/pkgs/development/haskell-modules/make-package-set.nix
@@ -210,22 +210,23 @@ in package-set { inherit pkgs lib callPackage; } self // {
         editedCabalFile = rev.sha256;
       }) firstRevision;
 
+    # String -> Src -> Either String AttrSet -> AttrSet -> HaskellPackage
     # Creates a Haskell package from a source package by calling cabal2nix on the source.
     callCabal2nixWithOptions = name: src: opts: args:
       let
-        checkOpts = x@{extraCabal2nixOptions ? "", srcModifier ? null}: { inherit extraCabal2nixOptions srcModifier; };
-        checkedOpts = if builtins.isString opts then checkOpts { extraCabal2nixOptions = opts; } else checkOpts opts;
-        extraCabal2nixOptions = checkedOpts.extraCabal2nixOptions;
-        srcModifier = checkedOpts.srcModifier;
-        defaultFilter = path: type:
+        hasExtensibleOpts = builtins.isAttrs opts;
+        extraCabal2nixOptions = if hasExtensibleOpts then opts.extraCabal2nixOptions else opts;
+        extraWhitelist = if hasExtensibleOpts && opts ? extraWhitelist then opts.extraWhitelist else _: false;
+        filter = path: type:
                    pkgs.lib.hasSuffix ".cabal" path ||
-                   baseNameOf path == "package.yaml";
+                   baseNameOf path == "package.yaml"||
+                   extraWhitelist path;
         defaultSrc = if pkgs.lib.canCleanSource src
-                  then pkgs.lib.cleanSourceWith { inherit src; filter = defaultFilter; }
+                  then pkgs.lib.cleanSourceWith { inherit src filter; }
                 else src;
         expr = self.haskellSrc2nix {
           inherit name extraCabal2nixOptions;
-          src = if srcModifier == null then defaultSrc else srcModifier src;
+          src = defaultSrc;
         };
       in overrideCabal (orig: {
            inherit src;
