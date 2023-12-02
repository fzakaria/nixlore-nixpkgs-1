From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 36/40] mesa: depend on elfutils instead of unmaintained libelf
Date: Sat, 02 Dec 2023 01:52:28 +0000
Message-ID: <271568.patch.738d6f6cc5de@nixpkgs.nixlore.dev>
In-Reply-To: <271568@nixpkgs.nixlore.dev>
References: <271568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271568/commits/738d6f6cc5de26cb4e02a57199db71d76eb5a5c9
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See nixos/nixpkgs#271473
---
 pkgs/development/libraries/mesa/default.nix | 22 ++++++++++-----------
 1 file changed, 11 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
index af5ea8d50319..e9416d4b9860 100644
--- a/pkgs/development/libraries/mesa/default.nix
+++ b/pkgs/development/libraries/mesa/default.nix
@@ -22,7 +22,7 @@
 , libffi
 , libomxil-bellagio
 , libva-minimal
-, libelf
+, elfutils
 , libvdpau
 , libglvnd
 , libunwind
@@ -245,26 +245,26 @@ let
     ++ lib.optional (vulkanLayers != [ ]) "-D vulkan-layers=${builtins.concatStringsSep "," vulkanLayers}";
 
     buildInputs = with xorg; [
+      elfutils
       expat
       glslang
-      llvmPackages.libllvm
-      libglvnd
-      xorgproto
       libX11
       libXext
-      libxcb
-      libXt
       libXfixes
-      libxshmfence
       libXrandr
-      libffi
-      libvdpau
-      libelf
+      libXt
       libXvMC
+      libffi
+      libglvnd
       libpthreadstubs
+      libunwind
+      libvdpau
+      libxcb
+      libxshmfence
+      llvmPackages.libllvm
+      xorgproto
       openssl /*or another sha1 provider*/
       zstd
-      libunwind
       python3Packages.python # for shebang
     ] ++ lib.optionals haveWayland [ wayland wayland-protocols ]
     ++ lib.optionals stdenv.isLinux [ libomxil-bellagio libva-minimal udev lm_sensors ]
