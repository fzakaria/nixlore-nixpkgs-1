From: "Henrik Lievonen" <henrik.lievonen@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] factorio: remove experimental factorio-mods
Date: Sat, 08 Mar 2025 20:13:36 +0000
Message-ID: <388285.patch.430697a39461@nixpkgs.nixlore.dev>
In-Reply-To: <388285@nixpkgs.nixlore.dev>
References: <388285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388285/commits/430697a3946177609f63f6a1a441bee092995cb6
X-GitHub-Login: henkkuli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/factorio/utils.nix | 42 +-----------------------------
 1 file changed, 1 insertion(+), 41 deletions(-)

diff --git a/pkgs/by-name/fa/factorio/utils.nix b/pkgs/by-name/fa/factorio/utils.nix
index de9141985ab1..3a72619d8f06 100644
--- a/pkgs/by-name/fa/factorio/utils.nix
+++ b/pkgs/by-name/fa/factorio/utils.nix
@@ -9,12 +9,7 @@
 let
   inherit (lib)
     flatten
-    head
-    optionals
     optionalString
-    removeSuffix
-    replaceStrings
-    splitString
     unique
     ;
 in
@@ -24,8 +19,7 @@ in
     modsDatFile: # data file for mod settings
     extraModList: # extra content for mod-list.json
     let
-      recursiveDeps = modDrv: [ modDrv ] ++ map recursiveDeps modDrv.deps;
-      modDrvs = unique (flatten (map recursiveDeps mods));
+      modDrvs = unique (flatten mods);
 
       modList = map (mod: {
         name = mod.pname;
@@ -54,37 +48,6 @@ in
         '');
     };
 
-  modDrv =
-    { allRecommendedMods, allOptionalMods }:
-    {
-      src,
-      name ? null,
-      deps ? [ ],
-      optionalDeps ? [ ],
-      recommendedDeps ? [ ],
-    }:
-    stdenv.mkDerivation {
-
-      inherit src;
-
-      # Use the name of the zip, but endstrip ".zip" and possibly the querystring that gets left in by fetchurl
-      name = replaceStrings [ "_" ] [ "-" ] (
-        if name != null then name else removeSuffix ".zip" (head (splitString "?" src.name))
-      );
-
-      deps =
-        deps ++ optionals allOptionalMods optionalDeps ++ optionals allRecommendedMods recommendedDeps;
-
-      preferLocalBuild = true;
-      buildCommand = ''
-        mkdir -p $out
-        srcBase=$(basename $src)
-        srcBase=''${srcBase#*-}  # strip nix hash
-        srcBase=''${srcBase%\?*} # strip querystring leftover from fetchurl
-        cp $src $out/$srcBase
-      '';
-    };
-
   modsFromLock =
     lockFile:
     let
@@ -116,9 +79,6 @@ in
               mkdir -p $out
               ln -s $src $out/${file_name}
             '';
-
-            # The mod has no _Nix_ dependencies
-            deps = [ ];
           };
 
         in
