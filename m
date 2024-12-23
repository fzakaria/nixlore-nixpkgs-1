From: =?utf-8?q?Daniel_H=C3=B6xtermann?= <daniel@hxtm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xpra: fix xpraWithNvenc build
Date: Mon, 23 Dec 2024 07:51:15 +0000
Message-ID: <367573.patch.3851179669c0@nixpkgs.nixlore.dev>
In-Reply-To: <367573@nixpkgs.nixlore.dev>
References: <367573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367573/commits/3851179669c002c77377883b3a6965278479277f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fs/bin/build_cuda_kernels.py was missing shebang fixup.

clang will be necessary for incoming staging changes.

Tested-by: Corbin Wunderlich <corbin@wcopy.net>
With-suggestions-by: Corbin Wunderlich <corbin@wcopy.net>
Co-authored-by: Arne Keller <arne.keller@posteo.de>
(cherry picked from commit 9787d984717fa94e45cecb3f66a5bcb713a3bf79)
---
 pkgs/tools/X11/xpra/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/tools/X11/xpra/default.nix b/pkgs/tools/X11/xpra/default.nix
index 52b9b80bd30e..d5820048b0f0 100644
--- a/pkgs/tools/X11/xpra/default.nix
+++ b/pkgs/tools/X11/xpra/default.nix
@@ -39,6 +39,7 @@
   xorg,
   xorgserver,
   xxHash,
+  clang,
 }:
 
 let
@@ -92,11 +93,14 @@ buildPythonApplication rec {
   postPatch = lib.optionalString stdenv.hostPlatform.isLinux ''
     substituteInPlace xpra/platform/posix/features.py \
       --replace-fail "/usr/bin/xdg-open" "${xdg-utils}/bin/xdg-open"
+
+    patchShebangs --build fs/bin/build_cuda_kernels.py
   '';
 
   INCLUDE_DIRS = "${pam}/include";
 
   nativeBuildInputs = [
+    clang
     gobject-introspection
     pkg-config
     wrapGAppsHook3
