From: "DaniD3v" <sch220233@spengergasse.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/15] sddm-astronaut: migrate to buildSddmThemePackage
Date: Sun, 01 Jun 2025 10:45:37 +0000
Message-ID: <412905.patch.b612b6b83c95@nixpkgs.nixlore.dev>
In-Reply-To: <412905@nixpkgs.nixlore.dev>
References: <412905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412905/commits/b612b6b83c9501ed2537ea554bb73672914d1598
X-GitHub-Login: DaniD3v
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sd/sddm-astronaut/package.nix | 44 ++++++----------------
 1 file changed, 11 insertions(+), 33 deletions(-)

diff --git a/pkgs/by-name/sd/sddm-astronaut/package.nix b/pkgs/by-name/sd/sddm-astronaut/package.nix
index 6e25e8650ed2..0003d968ad34 100644
--- a/pkgs/by-name/sd/sddm-astronaut/package.nix
+++ b/pkgs/by-name/sd/sddm-astronaut/package.nix
@@ -1,20 +1,16 @@
 {
   lib,
-  stdenvNoCC,
+  buildSddmThemePackage,
   fetchFromGitHub,
   installFonts,
   kdePackages,
-  formats,
   nix-update-script,
-  themeConfig ? null,
   embeddedTheme ? "astronaut",
+
+  # deprecated in favor of `.withConfig`
+  themeConfig ? null,
 }:
-let
-  configFile = (formats.ini { }).generate "" { General = themeConfig; };
-  basePath = "$out/share/sddm/themes/sddm-astronaut-theme";
-  sedString = "ConfigFile=Themes/";
-in
-stdenvNoCC.mkDerivation {
+buildSddmThemePackage {
   pname = "sddm-astronaut";
   version = "0-unstable-2026-09-18";
 
@@ -25,36 +21,18 @@ stdenvNoCC.mkDerivation {
     hash = "sha256-BujSjoQlMH6PZIfn3Ox7hp6JFb2aRGtALOnpAGqqyNE=";
   };
 
-  dontWrapQtApps = true;
-
   nativeBuildInputs = [ installFonts ];
 
-  propagatedBuildInputs = with kdePackages; [
-    # avoid .dev outputs propagation
-    qtsvg.out
+  sddmBuildInputs = with kdePackages; [
     qtmultimedia.out
     qtvirtualkeyboard.out
   ];
 
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p ${basePath}
-    cp -r $src/* ${basePath}
-  ''
-  + lib.optionalString (embeddedTheme != "astronaut") ''
-
-    # Replaces astronaut.conf with embedded theme in metadata.desktop on line 9.
-    # ConfigFile=Themes/astronaut.conf.
-    sed -i "s|^${sedString}.*\\.conf$|${sedString}${embeddedTheme}.conf|" ${basePath}/metadata.desktop
-  ''
-  + lib.optionalString (themeConfig != null) ''
-    chmod u+w ${basePath}/Themes/
-    ln -sf ${configFile} ${basePath}/Themes/${embeddedTheme}.conf.user
-  ''
-  + ''
-    runHook postInstall
-  '';
+  configPath = "Themes/${embeddedTheme}.conf";
+  configOverrides =
+    lib.warnIf (themeConfig != null)
+      "sddm-astronaut: `themeConfig` is deprecated, use `sddm-astronaut.withConfig { ... }` instead"
+      (if themeConfig != null then themeConfig else { });
 
   passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
 
