From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] blackmagic-desktop-video: use `gcc`, not `gcc7`
Date: Mon, 16 Sep 2024 08:55:57 +0000
Message-ID: <342242.patch.661e2b4fb9e9@nixpkgs.nixlore.dev>
In-Reply-To: <342242@nixpkgs.nixlore.dev>
References: <342242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342242/commits/661e2b4fb9e9bb118791693f04cc23c5cd4befb6
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`gcc7` will soon be removed from `nixpkgs`. Switch the package to use a
default version of `gcc`.
---
 pkgs/by-name/bl/blackmagic-desktop-video/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bl/blackmagic-desktop-video/package.nix b/pkgs/by-name/bl/blackmagic-desktop-video/package.nix
index a9a0e6b3d893..990b549e4c60 100644
--- a/pkgs/by-name/bl/blackmagic-desktop-video/package.nix
+++ b/pkgs/by-name/bl/blackmagic-desktop-video/package.nix
@@ -6,7 +6,7 @@
 , autoPatchelfHook
 , libcxx
 , libGL
-, gcc7
+, gcc
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "blackmagic-desktop-video";
@@ -16,7 +16,7 @@ stdenv.mkDerivation (finalAttrs: {
     autoPatchelfHook
     libcxx
     libGL
-    gcc7.cc.lib
+    gcc.cc.lib
   ];
 
   # yes, the below download function is an absolute mess.
