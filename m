From: "Fazzi" <faaris.ansari@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] linuxPackages.xone: 0.3-unstable-2024-04-25 -> 0.3-unstable-2024-12-23
Date: Mon, 24 Feb 2025 18:21:26 +0000
Message-ID: <384828.patch.696b25cba906@nixpkgs.nixlore.dev>
In-Reply-To: <384828@nixpkgs.nixlore.dev>
References: <384828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384828/commits/696b25cba906a7b9e108d4a7ab3f70dc9dc9fc15
X-GitHub-Login: fxzzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

switch to a fork of the original repo from dlundqvist. It already
contains commits to fix builds for 6.11+ kernels, and contains other
minor changes. This allows us to drop the patches which we were
previously applying. The upstream repo from medusalix seems to be abandoned,
and the maintainer of said repo hasn't had any communication on the
support discord server since March 2024.
---
 pkgs/os-specific/linux/xone/default.nix | 28 +++++--------------------
 1 file changed, 5 insertions(+), 23 deletions(-)

diff --git a/pkgs/os-specific/linux/xone/default.nix b/pkgs/os-specific/linux/xone/default.nix
index 8dc565438aab..2d25ba6cdb67 100644
--- a/pkgs/os-specific/linux/xone/default.nix
+++ b/pkgs/os-specific/linux/xone/default.nix
@@ -3,37 +3,19 @@
   lib,
   fetchFromGitHub,
   kernel,
-  fetchpatch,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "xone";
-  version = "0.3-unstable-2024-04-25";
+  version = "0.3-unstable-2024-12-23";
 
   src = fetchFromGitHub {
-    owner = "medusalix";
+    owner = "dlundqvist";
     repo = "xone";
-    rev = "29ec3577e52a50f876440c81267f609575c5161e";
-    hash = "sha256-ZKIV8KtrFEyabQYzWpxz2BvOAXKV36ufTI87VpIfkFs=";
+    rev = "6b9d59aed71f6de543c481c33df4705d4a590a31";
+    hash = "sha256-MpxP2cb0KEPKaarjfX/yCbkxIFTwwEwVpTMhFcis+A4=";
   };
 
-  patches = [
-    # Fix build on kernel 6.11
-    # https://github.com/medusalix/xone/pull/48
-    (fetchpatch {
-      name = "kernel-6.11.patch";
-      url = "https://github.com/medusalix/xone/commit/28df566c38e0ee500fd5f74643fc35f21a4ff696.patch";
-      hash = "sha256-X14oZmxqqZJoBZxPXGZ9R8BAugx/hkSOgXlGwR5QCm8=";
-    })
-    # Fix build on kernel 6.12
-    # https://github.com/medusalix/xone/pull/53
-    (fetchpatch {
-      name = "kernel-6.12.patch";
-      url = "https://github.com/medusalix/xone/commit/d88ea1e8b430d4b96134e43ca1892ac48334578e.patch";
-      hash = "sha256-zQK1tuxu2ZmKxPO0amkfcT/RFBSkU2pWD0qhGyCCHXI=";
-    })
-  ];
-
   setSourceRoot = ''
     export sourceRoot=$(pwd)/${finalAttrs.src.name}
   '';
@@ -54,7 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = with lib; {
     description = "Linux kernel driver for Xbox One and Xbox Series X|S accessories";
-    homepage = "https://github.com/medusalix/xone";
+    homepage = "https://github.com/dlundqvist/xone";
     license = licenses.gpl2Plus;
     maintainers = with lib.maintainers; [
       rhysmdnz
