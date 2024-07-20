From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] s2n-tls: appy nixfmt
Date: Sat, 20 Jul 2024 20:57:56 +0000
Message-ID: <328744.patch.4c8cfaeb53d9@nixpkgs.nixlore.dev>
In-Reply-To: <328744@nixpkgs.nixlore.dev>
References: <328744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328744/commits/4c8cfaeb53d96bd9d243bae2ea656759e2e30013
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/libraries/s2n-tls/default.nix | 34 +++++++++++--------
 1 file changed, 20 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/libraries/s2n-tls/default.nix b/pkgs/development/libraries/s2n-tls/default.nix
index d8bb4a55ed59..b2f8e3ee2e93 100644
--- a/pkgs/development/libraries/s2n-tls/default.nix
+++ b/pkgs/development/libraries/s2n-tls/default.nix
@@ -1,9 +1,10 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, cmake
-, openssl
-, nix
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  openssl,
+  nix,
 }:
 
 stdenv.mkDerivation rec {
@@ -19,17 +20,22 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ cmake ];
 
-  outputs = [ "out" "dev" ];
+  outputs = [
+    "out"
+    "dev"
+  ];
 
   buildInputs = [ openssl ]; # s2n-config has find_dependency(LibCrypto).
 
-  cmakeFlags = [
-    "-DBUILD_SHARED_LIBS=ON"
-    "-DUNSAFE_TREAT_WARNINGS_AS_ERRORS=OFF" # disable -Werror
-  ] ++ lib.optionals stdenv.hostPlatform.isMips64 [
-    # See https://github.com/aws/s2n-tls/issues/1592 and https://github.com/aws/s2n-tls/pull/1609
-    "-DS2N_NO_PQ=ON"
-  ];
+  cmakeFlags =
+    [
+      "-DBUILD_SHARED_LIBS=ON"
+      "-DUNSAFE_TREAT_WARNINGS_AS_ERRORS=OFF" # disable -Werror
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isMips64 [
+      # See https://github.com/aws/s2n-tls/issues/1592 and https://github.com/aws/s2n-tls/pull/1609
+      "-DS2N_NO_PQ=ON"
+    ];
 
   propagatedBuildInputs = [ openssl ]; # s2n-config has find_dependency(LibCrypto).
 
