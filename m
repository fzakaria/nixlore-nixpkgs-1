From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cpp-netlib: pin boost, unbreak
Date: Sat, 03 May 2025 18:26:30 +0000
Message-ID: <403979.patch.048543d63c60@nixpkgs.nixlore.dev>
In-Reply-To: <403979@nixpkgs.nixlore.dev>
References: <403979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403979/commits/048543d63c60aa947e172d985603a8fa8a7fd490
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes https://hydra.nixos.org/build/282599473

I tried bumping to unstable (https://github.com/cpp-netlib/cpp-netlib/compare/cpp-netlib-0.13.0-final...552ce94bd91c055f11ba524adf0ca0712063d711) which claims to support boost183, but with no luck.
The cpp-netlib freebsd port notes that cpp-netlib is broken for boost>=1.87, but I could no manage to build it with boost186 even with their settings and clang.
---
 pkgs/by-name/cp/cpp-netlib/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cp/cpp-netlib/package.nix b/pkgs/by-name/cp/cpp-netlib/package.nix
index 307c466ea6ef..decceeb7a845 100644
--- a/pkgs/by-name/cp/cpp-netlib/package.nix
+++ b/pkgs/by-name/cp/cpp-netlib/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchFromGitHub,
   cmake,
-  boost,
+  boost181,
   openssl,
 }:
 
@@ -21,7 +21,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ cmake ];
   buildInputs = [
-    boost
+    boost181
     openssl
   ];
 
