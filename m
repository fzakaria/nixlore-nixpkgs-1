From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgsi686Linux.vulkan-loader: drop upstreamed 32-bit patch
Date: Sun, 19 Jan 2025 19:07:18 +0000
Message-ID: <375133.patch.d73d3329a625@nixpkgs.nixlore.dev>
In-Reply-To: <375133@nixpkgs.nixlore.dev>
References: <375133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375133/commits/d73d3329a625948103b5628d2b43d9ade105b5f0
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the change the build fails on `staging` as:

       > applying patch /nix/store/d4cmw6xgqzlqraj0xk9f4c5xsryc7amg-ecd88b5c6b1e4c072c55c8652d76513d74c5ad4e.patch
       > patching file CMakeLists.txt
       > Hunk #1 FAILED at 190.
---
 pkgs/by-name/vu/vulkan-loader/package.nix | 11 +----------
 1 file changed, 1 insertion(+), 10 deletions(-)

diff --git a/pkgs/by-name/vu/vulkan-loader/package.nix b/pkgs/by-name/vu/vulkan-loader/package.nix
index 10993aa0e20b..13724d423738 100644
--- a/pkgs/by-name/vu/vulkan-loader/package.nix
+++ b/pkgs/by-name/vu/vulkan-loader/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   cmake,
   pkg-config,
   libX11,
@@ -28,15 +27,7 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   patches =
-    [ ./fix-pkgconfig.patch ]
-    ++ lib.optionals stdenv.hostPlatform.is32bit [
-      # Backport patch to support 64-bit inodes on 32-bit systems
-      # FIXME: remove in next update
-      (fetchpatch {
-        url = "https://github.com/KhronosGroup/Vulkan-Loader/commit/ecd88b5c6b1e4c072c55c8652d76513d74c5ad4e.patch";
-        hash = "sha256-Ea+v+RfmVl8fRbkr2ETM3/7R4vp+jw7hvTq2hnw4V/0=";
-      })
-    ];
+    [ ./fix-pkgconfig.patch ];
 
   nativeBuildInputs = [
     cmake
