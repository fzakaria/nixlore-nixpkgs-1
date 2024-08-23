From: =?utf-8?q?Felix_Schr=C3=B6ter?= <dev@felschr.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pixelorama: 1.0.1 -> 1.0.2
Date: Fri, 23 Aug 2024 21:31:28 +0000
Message-ID: <336873.patch.515d3439b3a8@nixpkgs.nixlore.dev>
In-Reply-To: <336873@nixpkgs.nixlore.dev>
References: <336873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336873/commits/515d3439b3a8369241d62a7952e67d85159644c4
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Orama-Interactive/Pixelorama/releases/tag/v1.0.2
---
 pkgs/by-name/pi/pixelorama/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/pi/pixelorama/package.nix b/pkgs/by-name/pi/pixelorama/package.nix
index dfe9abf9632f..16f0a3ed06a3 100644
--- a/pkgs/by-name/pi/pixelorama/package.nix
+++ b/pkgs/by-name/pi/pixelorama/package.nix
@@ -21,9 +21,9 @@
 let
   preset =
     if stdenv.isLinux then
-      if stdenv.is64bit then "Linux/X11 64-bit" else "Linux/X11 32-bit"
+      if stdenv.is64bit then "Linux 64-bit" else "Linux 32-bit"
     else if stdenv.isDarwin then
-      "Mac OSX"
+      "macOS"
     else
       throw "unsupported platform";
 
@@ -31,13 +31,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "pixelorama";
-  version = "1.0.1";
+  version = "1.0.2";
 
   src = fetchFromGitHub {
     owner = "Orama-Interactive";
     repo = "Pixelorama";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-lfim5ZiykOhI1kgsu0ni2frUVHPRIPJdrGx6TuUQcSY=";
+    hash = "sha256-rFXUy6fvGKmB+aaNgiI+NNRG0xlj1migdetnU4iVDDQ=";
   };
 
   strictDeps = true;
