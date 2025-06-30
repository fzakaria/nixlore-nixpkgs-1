From: "Martino Fontana" <tinozzo123@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vulkan-hdr-layer-kwin6: remove
Date: Mon, 30 Jun 2025 14:47:53 +0000
Message-ID: <421268.patch.bda38818c2ea@nixpkgs.nixlore.dev>
In-Reply-To: <421268@nixpkgs.nixlore.dev>
References: <421268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421268/commits/bda38818c2ea75169d6960f6448a416aa0d47331
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vu/vulkan-hdr-layer-kwin6/package.nix     | 57 -------------------
 pkgs/top-level/aliases.nix                    |  1 +
 2 files changed, 1 insertion(+), 57 deletions(-)
 delete mode 100644 pkgs/by-name/vu/vulkan-hdr-layer-kwin6/package.nix

diff --git a/pkgs/by-name/vu/vulkan-hdr-layer-kwin6/package.nix b/pkgs/by-name/vu/vulkan-hdr-layer-kwin6/package.nix
deleted file mode 100644
index 30cbf761822b..000000000000
--- a/pkgs/by-name/vu/vulkan-hdr-layer-kwin6/package.nix
+++ /dev/null
@@ -1,57 +0,0 @@
-{
-  lib,
-  stdenv,
-  cmake,
-  fetchFromGitHub,
-  libX11,
-  meson,
-  ninja,
-  pkg-config,
-  unstableGitUpdater,
-  vulkan-headers,
-  vulkan-loader,
-  wayland-scanner,
-  wayland,
-}:
-
-stdenv.mkDerivation {
-  pname = "vulkan-hdr-layer-kwin6";
-  version = "0-unstable-2025-05-22";
-
-  depsBuildBuild = [ pkg-config ];
-
-  nativeBuildInputs = [
-    meson
-    ninja
-    pkg-config
-    cmake
-    wayland-scanner
-  ];
-
-  buildInputs = [
-    vulkan-headers
-    vulkan-loader
-    libX11
-    wayland
-  ];
-
-  strictDeps = true;
-
-  src = fetchFromGitHub {
-    owner = "Zamundaaa";
-    repo = "VK_hdr_layer";
-    rev = "1384036ea24a9bc38a5c684dac5122d5e3431ae6";
-    hash = "sha256-xm0S1vLE8MAov8gf6rN5ZKZAe6NMKfHDlUlmNd332qw=";
-    fetchSubmodules = true;
-  };
-
-  passthru.updateScript = unstableGitUpdater { };
-
-  meta = {
-    description = "Vulkan Wayland HDR WSI Layer (Xaver Hugl's fork for KWin 6)";
-    homepage = "https://github.com/Zamundaaa/VK_hdr_layer";
-    license = lib.licenses.mit;
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ d4rk ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index a7aaedff879e..aad46347637f 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2083,6 +2083,7 @@ mapAliases {
   void = throw "'void' has been removed due to lack of upstream maintenance"; # Added 2025-01-25
   volnoti = throw "'volnoti' has been removed due to lack of maintenance upstream."; # Added 2024-12-04
   vuze = throw "'vuze' was removed because it is unmaintained upstream and insecure (CVE-2018-13417). BiglyBT is a maintained fork."; # Added 2024-11-22
+  vulkan-hdr-layer-kwin6 = throw "'vulkan-hdr-layer-kwin6' was removed as it is unnecessary since Mesa 25.1"; # Added 2025-06-30
   vwm = throw "'vwm' was removed as it is broken and not maintained upstream"; # Added 2025-05-17
   inherit (libsForQt5.mauiPackages) vvave; # added 2022-05-17
 
