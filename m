From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libdeflate: enable tests
Date: Sat, 28 Dec 2024 10:38:45 +0000
Message-ID: <368784.patch.e923d7eb817e@nixpkgs.nixlore.dev>
In-Reply-To: <368784@nixpkgs.nixlore.dev>
References: <368784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368784/commits/e923d7eb817ef6f96145f641dd015f8528085e8a
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Initially I noticed libtiff tests failures on yet unreleased `gcc-15`.
This ended up being a compiler bug on libdeflate: https://gcc.gnu.org/PR118206

Let's enable tests on `libdeflate` to catch such bugs faster next time.
---
 pkgs/development/libraries/libdeflate/default.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libdeflate/default.nix b/pkgs/development/libraries/libdeflate/default.nix
index 00414a18fca8..f655b4019349 100644
--- a/pkgs/development/libraries/libdeflate/default.nix
+++ b/pkgs/development/libraries/libdeflate/default.nix
@@ -5,6 +5,7 @@
   fixDarwinDylibNames,
   pkgsStatic,
   cmake,
+  zlib,
   testers,
 }:
 
@@ -19,9 +20,12 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-bucVkRgZdzLe2HFzIP+Trq4+FJ5kLYdIVNUiJ2f52zg=";
   };
 
-  cmakeFlags = lib.optionals stdenv.hostPlatform.isStatic [ "-DLIBDEFLATE_BUILD_SHARED_LIB=OFF" ];
+  cmakeFlags = [
+    "-DLIBDEFLATE_BUILD_TESTS=ON"
+  ] ++ lib.optionals stdenv.hostPlatform.isStatic [ "-DLIBDEFLATE_BUILD_SHARED_LIB=OFF" ];
 
   nativeBuildInputs = [ cmake ] ++ lib.optional stdenv.hostPlatform.isDarwin fixDarwinDylibNames;
+  buildInputs = [ zlib ];
 
   passthru.tests = {
     static = pkgsStatic.libdeflate;
@@ -30,6 +34,8 @@ stdenv.mkDerivation (finalAttrs: {
     };
   };
 
+  doCheck = true;
+
   meta = with lib; {
     description = "Fast DEFLATE/zlib/gzip compressor and decompressor";
     license = licenses.mit;
