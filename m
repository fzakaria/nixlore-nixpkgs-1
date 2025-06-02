From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] libssh2: build with cmake to generate cmake files
Date: Mon, 02 Jun 2025 15:57:56 +0000
Message-ID: <413275.patch.550bf903f076@nixpkgs.nixlore.dev>
In-Reply-To: <413275@nixpkgs.nixlore.dev>
References: <413275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413275/commits/550bf903f0764ba7899f61cf245f26f2e4c2cca7
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libssh2/package.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libssh2/package.nix b/pkgs/by-name/li/libssh2/package.nix
index 0239ca729c6a..bacbaf1654c4 100644
--- a/pkgs/by-name/li/libssh2/package.nix
+++ b/pkgs/by-name/li/libssh2/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  cmakeMinimal,
   stdenv,
   fetchurl,
   openssl,
@@ -35,9 +36,16 @@ stdenv.mkDerivation rec {
     "devdoc"
   ];
 
-  propagatedBuildInputs = [ openssl ]; # see Libs: in libssh2.pc
+  nativeBuildInputs = [ cmakeMinimal ];
+
   buildInputs = [ zlib ] ++ lib.optional stdenv.hostPlatform.isMinGW windows.mingw_w64;
 
+  propagatedBuildInputs = [ openssl ]; # see Libs: in libssh2.pc
+
+  cmakeFlags = [
+    "-DENABLE_ZLIB_COMPRESSION=ON"
+  ];
+
   passthru.tests = {
     inherit
       aria2
