From: "SomeoneSerge" <else@someonex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] cudaPackages: cudb meta.platforms and licenses
Date: Thu, 15 May 2025 02:44:14 +0000
Message-ID: <407233.patch.fd595e229af9@nixpkgs.nixlore.dev>
In-Reply-To: <407233@nixpkgs.nixlore.dev>
References: <407233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407233/commits/fd595e229af99078ab336fdaa10083038102bb4f
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../generic-builders/manifest.nix             | 24 +++----------------
 pkgs/top-level/cuda-packages.nix              |  5 ++++
 2 files changed, 8 insertions(+), 21 deletions(-)

diff --git a/pkgs/development/cuda-modules/generic-builders/manifest.nix b/pkgs/development/cuda-modules/generic-builders/manifest.nix
index f36cc2d989ad..6c2da4b47b45 100644
--- a/pkgs/development/cuda-modules/generic-builders/manifest.nix
+++ b/pkgs/development/cuda-modules/generic-builders/manifest.nix
@@ -27,6 +27,7 @@
   # See ./modules/generic/manifests/feature/release.nix
   featureRelease,
   cudaMajorMinorVersion,
+  _cudb,
 }:
 let
   inherit (lib)
@@ -34,7 +35,6 @@ let
     lists
     strings
     trivial
-    licenses
     teams
     sourceTypes
     ;
@@ -321,31 +321,13 @@ in
     description = "${redistribRelease.name}. By downloading and using the packages you accept the terms and conditions of the ${finalAttrs.meta.license.shortName}";
     sourceProvenance = [ sourceTypes.binaryNativeCode ];
     broken = lists.any trivial.id (attrsets.attrValues finalAttrs.brokenConditions);
-    platforms = trivial.pipe supportedRedistArchs [
-      # Map each redist arch to the equivalent nix system or null if there is no equivalent.
-      (builtins.map flags.getNixSystem)
-      # Filter out unsupported systems
-      (builtins.filter (nixSystem: !(strings.hasPrefix "unsupported-" nixSystem)))
-    ];
+    platforms = builtins.attrNames _cudb.recipes.${pname}.platforms;
     badPlatforms =
       let
         isBadPlatform = lists.any trivial.id (attrsets.attrValues finalAttrs.badPlatformsConditions);
       in
       lists.optionals isBadPlatform finalAttrs.meta.platforms;
-    license =
-      if redistName == "cuda" then
-        # Add the package-specific license.
-        let
-          licensePath =
-            if redistribRelease.license_path != null then
-              redistribRelease.license_path
-            else
-              "${pname}/LICENSE.txt";
-          url = "https://developer.download.nvidia.com/compute/cuda/redist/${licensePath}";
-        in
-        lib.licenses.nvidiaCudaRedist // { inherit url; }
-      else
-        licenses.unfree;
+    license = _cudb.licenses.${_cudb.recipes.${pname}.license}.compiled;
     teams = [ teams.cuda ];
   };
 })).overrideAttrs
diff --git a/pkgs/top-level/cuda-packages.nix b/pkgs/top-level/cuda-packages.nix
index 740efe03b346..51dee7513e9c 100644
--- a/pkgs/top-level/cuda-packages.nix
+++ b/pkgs/top-level/cuda-packages.nix
@@ -51,6 +51,9 @@ let
       ;
   };
 
+  # TODO: Expose limited version
+  _cudb = (import ../development/cuda-modules/db { }).config;
+
   mkVersionedPackageName =
     name: version: name + "_" + strings.replaceStrings [ "." ] [ "_" ] (versions.majorMinor version);
 
@@ -138,6 +141,8 @@ let
         lib.packagesFromDirectoryRecursive {
           inherit (final) callPackage;
           directory = ../development/cuda-modules/packages;
+        } // {
+          inherit _cudb;
         }
       )
       (import ../development/cuda-modules/cuda/extension.nix { inherit cudaMajorMinorVersion lib; })
