From: "mangoiv" <contact@mangoiv.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] haskell-language-server: low-tech solution for removing hls plugins
Date: Sun, 17 Mar 2024 16:44:11 +0000
Message-ID: <296698.patch.d0a847878bd4@nixpkgs.nixlore.dev>
In-Reply-To: <296698@nixpkgs.nixlore.dev>
References: <296698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296698/commits/d0a847878bd4fc8f8951f2910bfd63918187690c
X-GitHub-Login: MangoIV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-language-server/withWrapper.nix     | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tools/haskell/haskell-language-server/withWrapper.nix b/pkgs/development/tools/haskell/haskell-language-server/withWrapper.nix
index 14cc0760be22..12045cacbded 100644
--- a/pkgs/development/tools/haskell/haskell-language-server/withWrapper.nix
+++ b/pkgs/development/tools/haskell/haskell-language-server/withWrapper.nix
@@ -18,6 +18,10 @@
 #
 # Maintainers: if a new formatter is added, add it here and down in knownFormatters
 , supportedFormatters ? [ "ormolu" "fourmolu" "floskell" "stylish-haskell" ]
+
+# remove support for plugins, example:
+# [{cabalFlag = "stan"; packages = ["hls-stan-plugin"];}]
+, removePlugins ? []
 }:
 
 # make sure the user only sets GHC versions that actually exist
@@ -91,17 +95,22 @@ let
 
   # Given the list of `supportedFormatters`, remove every formatter that we know of (knownFormatters)
   # by disabling the cabal flag and also removing the formatter libraries.
-  removeUnnecessaryFormatters =
+  unnecessaryFormatterPlugins =
     let
       # only formatters that were not requested
       unwanted = lib.pipe knownFormatters [
         (lib.filterAttrs (fmt: _: ! (lib.elem fmt supportedFormatters)))
         lib.attrsToList
+        (map (x: x.value))
       ];
+     in unwanted;
+
+  removeUnwantedPlugins = unwanted:
+    let
       # all flags to disable
-      flags = map (fmt: fmt.value.cabalFlag) unwanted;
+      flags = map (fmt: fmt.cabalFlag) unwanted;
       # all dependencies to remove from hls
-      deps = lib.concatMap (fmt: fmt.value.packages) unwanted;
+      deps = lib.concatMap (fmt: fmt.packages) unwanted;
 
       # remove nulls from a list
       stripNulls = lib.filter (x: x != null);
@@ -128,7 +137,7 @@ let
         '';
       }))
       ((if dynamic then enableCabalFlag else disableCabalFlag) "dynamic")
-      removeUnnecessaryFormatters
+      (removeUnwantedPlugins (unnecessaryFormatterPlugins ++ removePlugins))
     ]
     ++ lib.optionals (!dynamic) [
       justStaticExecutables
