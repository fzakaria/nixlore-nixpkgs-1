From: =?utf-8?q?PedroHLC_=E2=98=AD?= <root@pedrohlc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mesa: suport "all" in galliumDrivers and vulkanDrivers
Date: Fri, 15 Dec 2023 15:00:34 +0000
Message-ID: <274479.patch.48e01430790d@nixpkgs.nixlore.dev>
In-Reply-To: <274479@nixpkgs.nixlore.dev>
References: <274479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274479/commits/48e01430790d01062f73b8c56aa66c4d17fb9d67
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/mesa/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
index d28b5434e845..6050f5f4c97e 100644
--- a/pkgs/development/libraries/mesa/default.nix
+++ b/pkgs/development/libraries/mesa/default.nix
@@ -95,8 +95,10 @@ let
   withLibdrm = lib.meta.availableOn stdenv.hostPlatform libdrm;
 
   haveWayland = lib.elem "wayland" eglPlatforms;
-  haveZink = lib.elem "zink" galliumDrivers;
-  haveDozen = (lib.elem "d3d12" galliumDrivers) || (lib.elem "microsoft-experimental" vulkanDrivers);
+  haveAllGallium = lib.elem "all" galliumDrivers;
+  haveAllVulkan = lib.elem "all" vulkanDrivers;
+  haveZink = haveAllGallium || lib.elem "zink" galliumDrivers;
+  haveDozen = haveAllGallium || (lib.elem "d3d12" galliumDrivers) || haveAllVulkan || (lib.elem "microsoft-experimental" vulkanDrivers);
 self = stdenv.mkDerivation {
   pname = "mesa";
   inherit version;
