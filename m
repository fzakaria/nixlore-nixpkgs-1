From: "0x1c" <kbalint@0x1c.zip>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] jadx: Fix compilation and icon resizing
Date: Sun, 04 Aug 2024 14:23:33 +0000
Message-ID: <332253.patch.1b44695deba7@nixpkgs.nixlore.dev>
In-Reply-To: <332253@nixpkgs.nixlore.dev>
References: <332253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332253/commits/1b44695deba7700f9dd47f71f21d1e6e58de384a
X-GitHub-Login: bsendpacket
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Add launch4j/3.50/workdir-linux64 to deps.json to resolve compilation errors on
  Linux
- Use graphicsmagick instead of imagemagick, as resizing was causing a
  segfault

The Linux version of the launch4j dependency was not added to the
deps.json file, causing compilation issues. Furthermore, upon attempting
to resize the icon files with imagemagick, a segfault was hit. The
graphicsmagick library seems to resize the icons without problem.
---
 pkgs/tools/security/jadx/default.nix | 12 +++++++++---
 pkgs/tools/security/jadx/deps.json   |  3 +++
 2 files changed, 12 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/security/jadx/default.nix b/pkgs/tools/security/jadx/default.nix
index 171f36725682..98ef580a945b 100644
--- a/pkgs/tools/security/jadx/default.nix
+++ b/pkgs/tools/security/jadx/default.nix
@@ -6,7 +6,7 @@
   jdk,
   quark-engine,
   makeWrapper,
-  imagemagick,
+  graphicsmagick,
   makeDesktopItem,
   copyDesktopItems,
   desktopToDarwinBundle,
@@ -26,7 +26,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     gradle
     jdk
-    imagemagick
+    graphicsmagick
     makeWrapper
     copyDesktopItems
   ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ desktopToDarwinBundle ];
@@ -60,14 +60,20 @@ stdenv.mkDerivation (finalAttrs: {
         jadx-gui/src/main/resources/logos/jadx-logo-"$size"px.png \
         $out/share/icons/hicolor/"$size"x"$size"/apps/jadx.png
     done
+
     for size in 64 128 256; do
       mkdir -p $out/share/icons/hicolor/"$size"x"$size"/apps
-      convert -resize "$size"x"$size" jadx-gui/src/main/resources/logos/jadx-logo.png $out/share/icons/hicolor/"$size"x"$size"/apps/jadx.png
+      gm convert -resize "$size"x"$size" jadx-gui/src/main/resources/logos/jadx-logo.png $out/share/icons/hicolor/"$size"x"$size"/apps/jadx.png
     done
 
     runHook postInstall
   '';
 
+  # for size in 64 128 256; do
+  #   mkdir -p $out/share/icons/hicolor/"$size"x"$size"/apps
+  #   convert -resize "$size"x"$size" jadx-gui/src/main/resources/logos/jadx-logo.png $out/share/icons/hicolor/"$size"x"$size"/apps/jadx.png
+  # done
+
   desktopItems = [
     (makeDesktopItem {
       name = "jadx";
diff --git a/pkgs/tools/security/jadx/deps.json b/pkgs/tools/security/jadx/deps.json
index 83dc122c6a39..ea0dcdb5183e 100644
--- a/pkgs/tools/security/jadx/deps.json
+++ b/pkgs/tools/security/jadx/deps.json
@@ -911,6 +911,9 @@
   "net/sf/launch4j#launch4j/3.50/workdir-mac": {
    "jar": "sha256-ciYD+rZJnfaTUvdmC5+Y8MSF6aREBAD/f6PWJ/kXOyQ="
   },
+  "net/sf/launch4j#launch4j/3.50/workdir-linux64": {
+   "jar": "sha256-/uvoOrT+Q5F+qn3/Jy3uDvP6hUvWgzRDRDDgjjoS8zA="
+  },
   "net/sf/saxon#Saxon-HE/10.6": {
    "jar": "sha256-bQjfguTthrarsaAse3SiaPz8XgBOg7tP8AbsOlCb01Y=",
    "pom": "sha256-otbdpDjoZKuTXzG0O1MFLE6HEalQVkJxkZBRPnb0Ekg="
