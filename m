From: "Alden Parker" <ajparker1401@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cyberchef: Add binary and desktop item
Date: Fri, 13 Jun 2025 04:16:12 +0000
Message-ID: <416329.patch.0c3e0f861782@nixpkgs.nixlore.dev>
In-Reply-To: <416329@nixpkgs.nixlore.dev>
References: <416329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416329/commits/0c3e0f861782e61ab4cd959718918ed32475e2bf
X-GitHub-Login: aldenparker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cy/cyberchef/package.nix | 44 ++++++++++++++++++++++++---
 1 file changed, 40 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/cy/cyberchef/package.nix b/pkgs/by-name/cy/cyberchef/package.nix
index a1655acfed86..bed595354e9e 100644
--- a/pkgs/by-name/cy/cyberchef/package.nix
+++ b/pkgs/by-name/cy/cyberchef/package.nix
@@ -1,30 +1,66 @@
 {
   lib,
   fetchzip,
+  fetchurl,
   stdenv,
+  makeDesktopItem,
 }:
 
-stdenv.mkDerivation rec {
-  pname = "cyberchef";
+let
+  icon = fetchurl {
+    url = "https://raw.githubusercontent.com/gchq/CyberChef/c57556f49f723863b9be15668fd240672cd15b09/src/web/static/images/cyberchef-512x512.png";
+    hash = "sha256-Lg9JbVHhdILdrRtxYFWSv9HNJUx98JOaTbs+IbS1eO0=";
+  };
+  desktopItem = (
+    makeDesktopItem {
+      name = "cyberchef";
+      desktopName = "Cyberchef";
+      exec = "cyberchef";
+      icon = "cyberchef";
+      comment = "Cyber Swiss Army Knife for encryption, encoding, compression and data analysis";
+      categories = [ "Development" ];
+    }
+  );
   version = "10.19.4";
+in
+stdenv.mkDerivation {
+  pname = "cyberchef";
+  inherit version;
 
   src = fetchzip {
     url = "https://github.com/gchq/CyberChef/releases/download/v${version}/CyberChef_v${version}.zip";
-    sha256 = "sha256-eOMo7kdxC5HfmMrKUhGZU3vnBXibO2Fz1ftIS9RAbjY=";
+    hash = "sha256-eOMo7kdxC5HfmMrKUhGZU3vnBXibO2Fz1ftIS9RAbjY=";
     stripRoot = false;
   };
 
   installPhase = ''
     mkdir -p "$out/share/cyberchef"
+    mkdir -p "$out/bin"
+
     mv "CyberChef_v${version}.html" index.html
     mv * "$out/share/cyberchef"
+
+    cat <<INI > $out/bin/cyberchef
+    #!/bin/sh
+    xdg-open $out/share/cyberchef/index.html
+    INI
+
+    chmod +x $out/bin/cyberchef
+
+    install -m 444 -D ${icon} $out/share/icons/hicolor/512x512/apps/cyberchef.png
+
+    mkdir -p $out/share/applications/
+    cp ${desktopItem}/share/applications/*.desktop $out/share/applications/
   '';
 
   meta = {
     description = "Cyber Swiss Army Knife for encryption, encoding, compression and data analysis";
     homepage = "https://gchq.github.io/CyberChef";
     changelog = "https://github.com/gchq/CyberChef/blob/v${version}/CHANGELOG.md";
-    maintainers = with lib.maintainers; [ sebastianblunt ];
+    maintainers = with lib.maintainers; [
+      sebastianblunt
+      aldenparker
+    ];
     license = lib.licenses.asl20;
     platforms = lib.platforms.all;
   };
