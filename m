From: "d4rk" <d4rk@blackvoltage.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vulkan-hdr-layer-kwin6: 0-unstable-2024-10-19 -> 0-unstable-2024-12-27
Date: Sun, 05 Jan 2025 16:33:35 +0000
Message-ID: <371178.patch.4a70752e53d6@nixpkgs.nixlore.dev>
In-Reply-To: <371178@nixpkgs.nixlore.dev>
References: <371178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371178/commits/4a70752e53d6f9ff3d4a3c952969290186696909
X-GitHub-Login: d4rk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vu/vulkan-hdr-layer-kwin6/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/vu/vulkan-hdr-layer-kwin6/package.nix b/pkgs/by-name/vu/vulkan-hdr-layer-kwin6/package.nix
index d698760dbf22..387b8d43d221 100644
--- a/pkgs/by-name/vu/vulkan-hdr-layer-kwin6/package.nix
+++ b/pkgs/by-name/vu/vulkan-hdr-layer-kwin6/package.nix
@@ -7,6 +7,7 @@
   meson,
   ninja,
   pkg-config,
+  unstableGitUpdater,
   vulkan-headers,
   vulkan-loader,
   wayland-scanner,
@@ -15,7 +16,7 @@
 
 stdenv.mkDerivation rec {
   pname = "vulkan-hdr-layer-kwin6";
-  version = "0-unstable-2024-10-19";
+  version = "0-unstable-2024-12-27";
 
   depsBuildBuild = [ pkg-config ];
 
@@ -39,11 +40,13 @@ stdenv.mkDerivation rec {
   src = fetchFromGitHub {
     owner = "Zamundaaa";
     repo = "VK_hdr_layer";
-    rev = "e173f2617262664901039e3c821929afce05d2c1";
-    hash = "sha256-hBxRwbn29zFeHcRpfMF6I4piSASpN2AvZY0ci5Utj4U=";
+    rev = "1534ef826bfecf525a6c3154f2e3b52d640a79cf";
+    hash = "sha256-LaI7axY+O6MQ/7xdGlTO3ljydFAvqqdZpUI7A+B2Ilo=";
     fetchSubmodules = true;
   };
 
+  passthru.updateScript = unstableGitUpdater { };
+
   meta = {
     description = "Vulkan Wayland HDR WSI Layer (Xaver Hugl's fork for KWin 6)";
     homepage = "https://github.com/Zamundaaa/VK_hdr_layer";
