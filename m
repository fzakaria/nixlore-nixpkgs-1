From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] liblinphone: Enable LDAP support
Date: Fri, 20 Jun 2025 15:59:26 +0000
Message-ID: <418469.patch.039e6921d3d6@nixpkgs.nixlore.dev>
In-Reply-To: <418469@nixpkgs.nixlore.dev>
References: <418469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418469/commits/039e6921d3d6c3f20c1ddaa7688e7a9f85347799
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 pkgs/by-name/li/liblinphone/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/li/liblinphone/package.nix b/pkgs/by-name/li/liblinphone/package.nix
index e3eebef53ba3..f494d12dee92 100644
--- a/pkgs/by-name/li/liblinphone/package.nix
+++ b/pkgs/by-name/li/liblinphone/package.nix
@@ -15,6 +15,7 @@
   stdenv,
   xercesc,
   zxing-cpp,
+  bc-openldap,
 }:
 
 stdenv.mkDerivation rec {
@@ -46,6 +47,7 @@ stdenv.mkDerivation rec {
     "-DENABLE_STATIC=NO" # Do not build static libraries
     "-DENABLE_UNIT_TESTS=NO" # Do not build test executables
     "-DENABLE_STRICT=NO" # Do not build with -Werror
+    "-DENABLE_LDAP=ON"
   ];
 
   buildInputs = [
@@ -63,6 +65,8 @@ stdenv.mkDerivation rec {
     sqlite
     xercesc
     zxing-cpp
+
+    bc-openldap
   ];
 
   nativeBuildInputs = [
