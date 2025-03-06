From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pipewire: 1.2.7 -> 1.4.0
Date: Thu, 06 Mar 2025 13:50:29 +0000
Message-ID: <387599.patch.57cc1b49faeb@nixpkgs.nixlore.dev>
In-Reply-To: <387599@nixpkgs.nixlore.dev>
References: <387599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387599/commits/57cc1b49faeb8d6e67b0e353847ccd70d790b31d
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/pipewire/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/pipewire/default.nix b/pkgs/development/libraries/pipewire/default.nix
index 44cf13bddebe..7693d9866569 100644
--- a/pkgs/development/libraries/pipewire/default.nix
+++ b/pkgs/development/libraries/pipewire/default.nix
@@ -34,6 +34,7 @@
   libdrm,
   gst_all_1,
   ffmpeg,
+  fftwFloat,
   bluez,
   sbc,
   libfreeaptx,
@@ -56,6 +57,7 @@
   ffadoSupport ? x11Support && lib.systems.equals stdenv.buildPlatform stdenv.hostPlatform,
   ffado,
   libselinux,
+  libebur128,
 }:
 
 let
@@ -67,7 +69,7 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pipewire";
-  version = "1.2.7";
+  version = "1.4.0";
 
   outputs = [
     "out"
@@ -83,7 +85,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "pipewire";
     repo = "pipewire";
     rev = finalAttrs.version;
-    sha256 = "sha256-TV+2nz44a742bUfGnWt7zJAnO15eED5kAwyAgE5CQZ0=";
+    sha256 = "sha256-xhlRwodW79mD6Vj+NLvcWxuK9+W+4M5DeZUaU36OiQE=";
   };
 
   patches = [
@@ -112,10 +114,12 @@ stdenv.mkDerivation (finalAttrs: {
       dbus
       fdk_aac
       ffmpeg
+      fftwFloat
       glib
       gst_all_1.gst-plugins-base
       gst_all_1.gstreamer
       libcamera
+      libebur128
       libjack2
       libfreeaptx
       liblc3
