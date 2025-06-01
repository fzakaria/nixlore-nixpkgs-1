From: "DaniD3v" <sch220233@spengergasse.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/15] buildSddmThemePackage: add a withConfig passthru
Date: Sun, 01 Jun 2025 10:45:34 +0000
Message-ID: <412905.patch.b58bb7831661@nixpkgs.nixlore.dev>
In-Reply-To: <412905@nixpkgs.nixlore.dev>
References: <412905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412905/commits/b58bb783166167b760e879730c0fe418323c4682
X-GitHub-Login: DaniD3v
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/build-sddm-theme-package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/build-support/build-sddm-theme-package.nix b/pkgs/build-support/build-sddm-theme-package.nix
index bcc52bee7737..93d9eb895fea 100644
--- a/pkgs/build-support/build-sddm-theme-package.nix
+++ b/pkgs/build-support/build-sddm-theme-package.nix
@@ -13,7 +13,6 @@ lib.extendMkDerivation {
     "sddmBuildInputs"
     "srcThemeDir"
     "configPath"
-    "configOverrides"
   ];
 
   extendDrvArgs =
@@ -42,11 +41,13 @@ lib.extendMkDerivation {
       dontConfigure = true;
       dontBuild = true;
 
+      inherit configOverrides;
+
       patchPhase =
         let
           iniFormat = formats.ini { };
           configOverridesFile = iniFormat.generate "${finalAttrs.pname}-config-overrides" {
-            General = configOverrides;
+            General = finalAttrs.configOverrides;
           };
         in
         ''
@@ -69,7 +70,7 @@ lib.extendMkDerivation {
             "${srcThemeDir}/metadata.desktop"
 
           ${lib.optionalString (
-            configOverrides != { }
+            finalAttrs.configOverrides != { }
           ) ''ln -sf ${configOverridesFile} "${srcThemeDir}/${configPath}.user"''}
 
           runHook postPatch
@@ -87,6 +88,9 @@ lib.extendMkDerivation {
       passthru = passthru // {
         sddmThemeDir = "${finalAttrs.finalPackage}/${themeOutPath}";
 
+        # Rebuild the theme with different `configOverrides`
+        withConfig = configOverrides: finalAttrs.finalPackage.overrideAttrs { inherit configOverrides; };
+
         # Add the dependencies this theme needs to the given sddm package
         sddmPackageWith =
           sddm:
