From: "uxodb" <20535246+uxodb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sddm-astronaut: 1.0 -> 1.0-unstable-2025-01-05
Date: Fri, 10 Jan 2025 06:34:27 +0000
Message-ID: <372568.patch.0f3466491132@nixpkgs.nixlore.dev>
In-Reply-To: <372568@nixpkgs.nixlore.dev>
References: <372568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372568/commits/0f346649113229d803e24244a6bca886c4675672
X-GitHub-Login: uxodb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/themes/sddm-astronaut/default.nix | 26 ++++++++++++++++-----
 1 file changed, 20 insertions(+), 6 deletions(-)

diff --git a/pkgs/data/themes/sddm-astronaut/default.nix b/pkgs/data/themes/sddm-astronaut/default.nix
index e636c05ff328..21bf75833449 100644
--- a/pkgs/data/themes/sddm-astronaut/default.nix
+++ b/pkgs/data/themes/sddm-astronaut/default.nix
@@ -3,22 +3,25 @@
   lib,
   stdenvNoCC,
   themeConfig ? null,
+  embeddedTheme ? "astronaut",
 }:
 stdenvNoCC.mkDerivation rec {
   pname = "sddm-astronaut";
-  version = "1.0";
+  version = "1.0-unstable-2025-01-05";
 
   src = pkgs.fetchFromGitHub {
     owner = "Keyitdev";
     repo = "sddm-astronaut-theme";
-    rev = "48ea0a792711ac0c58cc74f7a03e2e7ba3dc2ac0";
-    hash = "sha256-kXovz813BS+Mtbk6+nNNdnluwp/7V2e3KJLuIfiWRD0=";
+    rev = "11c0bf6147bbea466ce2e2b0559e9a9abdbcc7c3";
+    hash = "sha256-gBSz+k/qgEaIWh1Txdgwlou/Lfrfv3ABzyxYwlrLjDk=";
   };
 
   dontWrapQtApps = true;
+
   propagatedBuildInputs = with pkgs.kdePackages; [
-    qt5compat
     qtsvg
+    qtmultimedia
+    qtvirtualkeyboard
   ];
 
   installPhase =
@@ -27,13 +30,21 @@ stdenvNoCC.mkDerivation rec {
       configFile = iniFormat.generate "" { General = themeConfig; };
 
       basePath = "$out/share/sddm/themes/sddm-astronaut-theme";
+      sedString = "ConfigFile=Themes/";
     in
     ''
       mkdir -p ${basePath}
       cp -r $src/* ${basePath}
     ''
+    + lib.optionalString (embeddedTheme != "astronaut") ''
+
+      # Replaces astronaut.conf with embedded theme in metadata.desktop on line 9.
+      # ConfigFile=Themes/astronaut.conf.
+      sed -i "s|^${sedString}.*\\.conf$|${sedString}${embeddedTheme}.conf|" ${basePath}/metadata.desktop
+    ''
     + lib.optionalString (themeConfig != null) ''
-      ln -sf ${configFile} ${basePath}/theme.conf.user
+      chmod u+w ${basePath}/Themes/
+      ln -sf ${configFile} ${basePath}/Themes/${embeddedTheme}.conf.user
     '';
 
   meta = {
@@ -42,6 +53,9 @@ stdenvNoCC.mkDerivation rec {
     license = lib.licenses.gpl3;
 
     platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ danid3v ];
+    maintainers = with lib.maintainers; [
+      danid3v
+      uxodb
+    ];
   };
 }
