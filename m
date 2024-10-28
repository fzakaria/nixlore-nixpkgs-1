From: "Tomo" <tomodachi94@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] exodus: format with nixfmt-rfc-style
Date: Mon, 28 Oct 2024 07:22:41 +0000
Message-ID: <351824.patch.46947f5db938@nixpkgs.nixlore.dev>
In-Reply-To: <351824@nixpkgs.nixlore.dev>
References: <351824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351824/commits/46947f5db93850249a5c23661648dff7262a471d
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../blockchains/exodus/default.nix            | 62 +++++++++++--------
 1 file changed, 35 insertions(+), 27 deletions(-)

diff --git a/pkgs/applications/blockchains/exodus/default.nix b/pkgs/applications/blockchains/exodus/default.nix
index 5e13ece9a51e..a2a46d081f9e 100644
--- a/pkgs/applications/blockchains/exodus/default.nix
+++ b/pkgs/applications/blockchains/exodus/default.nix
@@ -1,28 +1,29 @@
-{ stdenv
-, lib
-, fetchurl
-, unzip
-, glib
-, systemd
-, nss
-, nspr
-, gtk3-x11
-, pango
-, atk
-, cairo
-, gdk-pixbuf
-, xorg
-, xorg_sys_opengl
-, util-linux
-, alsa-lib
-, dbus
-, at-spi2-atk
-, cups
-, vivaldi-ffmpeg-codecs
-, libpulseaudio
-, at-spi2-core
-, libxkbcommon
-, mesa
+{
+  stdenv,
+  lib,
+  fetchurl,
+  unzip,
+  glib,
+  systemd,
+  nss,
+  nspr,
+  gtk3-x11,
+  pango,
+  atk,
+  cairo,
+  gdk-pixbuf,
+  xorg,
+  xorg_sys_opengl,
+  util-linux,
+  alsa-lib,
+  dbus,
+  at-spi2-atk,
+  cups,
+  vivaldi-ffmpeg-codecs,
+  libpulseaudio,
+  at-spi2-core,
+  libxkbcommon,
+  mesa,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -32,7 +33,10 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchurl {
     name = "exodus-linux-x64-${finalAttrs.version}.zip";
     url = "https://downloads.exodus.com/releases/exodus-linux-x64-${finalAttrs.version}.zip";
-    curlOptsList = [ "--user-agent" "Mozilla/5.0" ];
+    curlOptsList = [
+      "--user-agent"
+      "Mozilla/5.0"
+    ];
     hash = "sha256-+g7DdDrSVmBl1wCSCoJcO2gmbWQBnJUYqjT+GuDlCYw=";
   };
 
@@ -102,6 +106,10 @@ stdenv.mkDerivation (finalAttrs: {
     sourceProvenance = with sourceTypes; [ binaryNativeCode ];
     license = licenses.unfree;
     platforms = platforms.linux;
-    maintainers = with maintainers; [ mmahut rople380 Crafter ];
+    maintainers = with maintainers; [
+      mmahut
+      rople380
+      Crafter
+    ];
   };
 })
