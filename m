From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mesa: make wayland libs dependend on eglPlatform
Date: Tue, 24 Sep 2024 22:15:54 +0000
Message-ID: <344318.patch.4257439447ef@nixpkgs.nixlore.dev>
In-Reply-To: <344318@nixpkgs.nixlore.dev>
References: <344318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344318/commits/4257439447efd890e0cd123cc4c23816e6f3672e
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.freedesktop.org/mesa/mesa/-/blob/fd11bbbb90eba6b174371caf07a9b8ca51310730/meson.build?page=3#L404
https://gitlab.freedesktop.org/mesa/mesa/-/blob/fd11bbbb90eba6b174371caf07a9b8ca51310730/meson.build?page=3#L2014-2042
---
 pkgs/development/libraries/mesa/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
index 94a72143a71f..4919c8fa5b32 100644
--- a/pkgs/development/libraries/mesa/default.nix
+++ b/pkgs/development/libraries/mesa/default.nix
@@ -251,11 +251,12 @@ in stdenv.mkDerivation {
     spirv-llvm-translator
     udev
     vulkan-loader
-    wayland
-    wayland-protocols
     xcbutilkeysyms
     xorgproto
     zstd
+  ] ++ lib.optionals (lib.elem "wayland" eglPlatforms) [
+    wayland
+    wayland-protocols
   ] ++ lib.optionals withValgrind [
     valgrind-light
   ];
