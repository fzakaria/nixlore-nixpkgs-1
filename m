From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] moltenvk: build with the 15.0 SDK
Date: Fri, 11 Oct 2024 13:58:44 +0000
Message-ID: <347935.patch.d8b1a075a965@nixpkgs.nixlore.dev>
In-Reply-To: <347935@nixpkgs.nixlore.dev>
References: <347935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347935/commits/d8b1a075a9654dfc95eb04cf155dbf63b88a56f2
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Per the release notes for MoltenVK 1.2.10, it supports building with
Xcode 16, which has the 15.0 SDK.
---
 pkgs/by-name/mo/moltenvk/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mo/moltenvk/package.nix b/pkgs/by-name/mo/moltenvk/package.nix
index af16cc07adf3..e0de3c5faf22 100644
--- a/pkgs/by-name/mo/moltenvk/package.nix
+++ b/pkgs/by-name/mo/moltenvk/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchFromGitHub,
   gitUpdater,
-  apple-sdk_14,
+  apple-sdk_15,
   darwinMinVersionHook,
   cereal,
   libcxx,
@@ -28,7 +28,7 @@ stdenv.mkDerivation (finalAttrs: {
   strictDeps = true;
 
   buildInputs = [
-    apple-sdk_14
+    apple-sdk_15
     cereal
     (darwinMinVersionHook "10.15")
     glslang
