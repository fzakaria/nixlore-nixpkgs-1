From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] j: bring dependencies back
Date: Mon, 29 Jan 2024 03:32:08 +0000
Message-ID: <284672.patch.474df9392e4d@nixpkgs.nixlore.dev>
In-Reply-To: <284672@nixpkgs.nixlore.dev>
References: <284672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284672/commits/474df9392e4d461a44dd462b3d727cb0981b2738
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And add Darwin-specific ones.
---
 pkgs/by-name/j/j/package.nix | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/j/j/package.nix b/pkgs/by-name/j/j/package.nix
index a42e36eedc1b..e35f7ed2531b 100644
--- a/pkgs/by-name/j/j/package.nix
+++ b/pkgs/by-name/j/j/package.nix
@@ -1,8 +1,12 @@
 { lib
-, stdenv
+, bc
 , fetchFromGitHub
-, which
 , gmp
+, libedit
+, readline
+, stdenv
+, which
+, xcbuild
 , avx2Support ? stdenv.hostPlatform.avx2Support
 }:
 
@@ -23,10 +27,16 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     which
+  ]
+  ++ lib.optionals stdenv.isDarwin [
+    xcbuild.xcrun
   ];
 
   buildInputs = [
+    bc
     gmp
+    libedit
+    readline
   ];
 
   enableParallelBuilding = true;
