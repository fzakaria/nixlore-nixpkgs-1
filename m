From: "emilylange" <git@emilylange.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 014/100] electron-bin: copy over fixes from electron-source
Date: Mon, 03 Mar 2025 09:18:06 +0000
Message-ID: <386652.patch.ff0eb88b3598@nixpkgs.nixlore.dev>
In-Reply-To: <386652@nixpkgs.nixlore.dev>
References: <386652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386652/commits/ff0eb88b35982e8031a0033d74125d5f4bc96228
X-GitHub-Login: bluesheeptoken
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ref: 461a23c756c31f0925159601e46b16072f9f8920
Ref: 044343966568b5a7ba61a84c61098521bb2c835a
Ref: 6a0cf40cf4f06538bee3d040f2101348e1f8526f
Ref: 280c094f629d24742cac23039ba8e5ded901e786
Ref: 92a452733de4e8b4457aeba14fd9dae67411ca57
Ref: 8e7a0982431b8ad99070695221bdb2d317e08030
Ref: 99515b5c5071b358062a382d8b455633e7bfc76d
(cherry picked from commit f17378b5064789c524b635ed25988f59dc1cf24c)
---
 pkgs/development/tools/electron/binary/generic.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/development/tools/electron/binary/generic.nix b/pkgs/development/tools/electron/binary/generic.nix
index 5c518bd07048..f4da25739c2b 100644
--- a/pkgs/development/tools/electron/binary/generic.nix
+++ b/pkgs/development/tools/electron/binary/generic.nix
@@ -6,6 +6,7 @@
   wrapGAppsHook3,
   glib,
   gtk3,
+  gtk4,
   unzip,
   at-spi2-atk,
   libdrm,
@@ -26,6 +27,11 @@
   pango,
   systemd,
   pciutils,
+  libnotify,
+  pipewire,
+  libsecret,
+  libpulseaudio,
+  speechd-minimal,
 }:
 
 version: hashes:
@@ -93,6 +99,7 @@ let
     gdk-pixbuf
     glib
     gtk3
+    gtk4
     nss
     nspr
     xorg.libX11
@@ -107,6 +114,11 @@ let
     pciutils
     stdenv.cc.cc
     systemd
+    libnotify
+    pipewire
+    libsecret
+    libpulseaudio
+    speechd-minimal
     libdrm
     mesa
     libxkbcommon
@@ -126,6 +138,7 @@ let
     buildInputs = [
       glib
       gtk3
+      gtk4
     ];
 
     nativeBuildInputs = [
