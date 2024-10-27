From: "angel-val" <angel@angel-val.gay>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Added wayland-scanner build input to retroarch
Date: Sun, 27 Oct 2024 08:39:11 +0000
Message-ID: <351597.patch.3042d0c97cd2@nixpkgs.nixlore.dev>
In-Reply-To: <351597@nixpkgs.nixlore.dev>
References: <351597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351597/commits/3042d0c97cd210995b823bb85ca93eacab26fd7a
X-GitHub-Login: iam-angel-val
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/retroarch/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/emulators/retroarch/default.nix b/pkgs/applications/emulators/retroarch/default.nix
index 581315d933b1..378f514c95eb 100644
--- a/pkgs/applications/emulators/retroarch/default.nix
+++ b/pkgs/applications/emulators/retroarch/default.nix
@@ -36,6 +36,7 @@
 , udev
 , vulkan-loader
 , wayland
+, wayland-scanner
 , wrapQtAppsHook
 , zlib
 }:
@@ -76,7 +77,7 @@ stdenv.mkDerivation rec {
   ] ++
   lib.optional enableNvidiaCgToolkit nvidia_cg_toolkit ++
   lib.optional withVulkan vulkan-loader ++
-  lib.optional withWayland wayland ++
+  lib.optionals withWayland [wayland wayland-scanner] ++
   lib.optionals stdenv.hostPlatform.isLinux [
     alsa-lib
     dbus
