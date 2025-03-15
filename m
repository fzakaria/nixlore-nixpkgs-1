From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] dolphin-emu-primehack: do not add darwin-only dependencies when building for linux
Date: Sat, 15 Mar 2025 19:43:50 +0000
Message-ID: <390208.patch.5fe07e658060@nixpkgs.nixlore.dev>
In-Reply-To: <390208@nixpkgs.nixlore.dev>
References: <390208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390208/commits/5fe07e65806091015aeecbb576f8234d01de0b7d
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/dolphin-emu-primehack/package.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/do/dolphin-emu-primehack/package.nix b/pkgs/by-name/do/dolphin-emu-primehack/package.nix
index fc70ffade761..cddbe407e301 100644
--- a/pkgs/by-name/do/dolphin-emu-primehack/package.nix
+++ b/pkgs/by-name/do/dolphin-emu-primehack/package.nix
@@ -41,10 +41,9 @@
   libevdev,
   udev,
   vulkan-loader,
-
-  # - Inputs used for Darwin
-  libpng,
+  # darwin-only
   hidapi,
+  libpng,
 
   # passthru
   testers,
@@ -79,7 +78,6 @@ stdenv.mkDerivation (finalAttrs: {
       ffmpeg
       fmt
       gettext
-      hidapi
       libGL
       libGLU
       libSM
@@ -89,7 +87,6 @@ stdenv.mkDerivation (finalAttrs: {
       libXrandr
       libXxf86vm
       libao
-      libpng
       libpthreadstubs
       libpulseaudio
       libusb1
@@ -111,6 +108,10 @@ stdenv.mkDerivation (finalAttrs: {
       libevdev
       udev
       vulkan-loader
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
+      hidapi
+      libpng
     ];
 
   cmakeFlags =
