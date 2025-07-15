From: "Philipp Jungkamp" <p.jungkamp@gmx.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib60870: update mbedtls
Date: Tue, 15 Jul 2025 17:39:10 +0000
Message-ID: <425512.patch.938bb8784530@nixpkgs.nixlore.dev>
In-Reply-To: <425512@nixpkgs.nixlore.dev>
References: <425512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425512/commits/938bb87845300719169a1d2a450709c0100ae1e7
X-GitHub-Login: pjungkamp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lib60870/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/lib60870/package.nix b/pkgs/by-name/li/lib60870/package.nix
index a0913253a5ba..8a39f3d5d5e0 100644
--- a/pkgs/by-name/li/lib60870/package.nix
+++ b/pkgs/by-name/li/lib60870/package.nix
@@ -4,7 +4,7 @@
   stdenv,
   fetchFromGitHub,
   gitUpdater,
-  mbedtls_2,
+  mbedtls,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -28,9 +28,9 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [ cmake ];
 
-  buildInputs = [ mbedtls_2 ];
+  buildInputs = [ mbedtls ];
 
-  cmakeFlags = [ (lib.cmakeBool "WITH_MBEDTLS" true) ];
+  cmakeFlags = [ (lib.cmakeBool "WITH_MBEDTLS3" true) ];
 
   env.NIX_LDFLAGS = "-lmbedcrypto -lmbedx509 -lmbedtls";
 
