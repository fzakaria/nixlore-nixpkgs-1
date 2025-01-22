From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] SDL3: mesa -> libgbm
Date: Wed, 22 Jan 2025 06:41:46 +0000
Message-ID: <375759.patch.83aee5873c07@nixpkgs.nixlore.dev>
In-Reply-To: <375759@nixpkgs.nixlore.dev>
References: <375759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375759/commits/83aee5873c07e872f945d9c4c865229c1d512a77
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sd/sdl3/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sd/sdl3/package.nix b/pkgs/by-name/sd/sdl3/package.nix
index a215f75c1889..a160935701fb 100644
--- a/pkgs/by-name/sd/sdl3/package.nix
+++ b/pkgs/by-name/sd/sdl3/package.nix
@@ -19,7 +19,7 @@
   libpulseaudio,
   libusb1,
   libxkbcommon,
-  mesa,
+  libgbm,
   ninja,
   nix-update-script,
   nixosTests,
@@ -38,7 +38,7 @@
   ibusSupport ? stdenv.hostPlatform.isUnix && !stdenv.hostPlatform.isDarwin,
   jackSupport ? stdenv.hostPlatform.isLinux && !stdenv.hostPlatform.isAndroid,
   libdecorSupport ? stdenv.hostPlatform.isLinux && !stdenv.hostPlatform.isAndroid,
-  openglSupport ? lib.meta.availableOn stdenv.hostPlatform mesa,
+  openglSupport ? lib.meta.availableOn stdenv.hostPlatform libGL,
   pipewireSupport ? stdenv.hostPlatform.isLinux && !stdenv.hostPlatform.isAndroid,
   pulseaudioSupport ?
     config.pulseaudio or stdenv.hostPlatform.isLinux && !stdenv.hostPlatform.isAndroid,
@@ -110,7 +110,7 @@ stdenv.mkDerivation (finalAttrs: {
     ++ lib.optional dbusSupport dbus
     ++ lib.optionals drmSupport [
       libdrm
-      mesa # libgbm
+      libgbm
     ]
     ++ lib.optional jackSupport libjack2
     ++ lib.optional libdecorSupport libdecor
