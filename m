From: "Markus Heinrich" <68288772+markus-heinrich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libwbxml: fix build
Date: Mon, 23 Dec 2024 18:53:52 +0000
Message-ID: <367723.patch.c1c4345db2e8@nixpkgs.nixlore.dev>
In-Reply-To: <367723@nixpkgs.nixlore.dev>
References: <367723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367723/commits/c1c4345db2e8717bfc43dd6fea6f431d3c195d3d
X-GitHub-Login: markus-heinrich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libwbxml/package.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/li/libwbxml/package.nix b/pkgs/by-name/li/libwbxml/package.nix
index 294ef4ea3472..82036c7099f6 100644
--- a/pkgs/by-name/li/libwbxml/package.nix
+++ b/pkgs/by-name/li/libwbxml/package.nix
@@ -4,6 +4,8 @@
   lib,
   cmake,
   expat,
+  check,
+  pkg-config,
 }:
 
 stdenv.mkDerivation rec {
@@ -17,18 +19,18 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-yy8+CyNKXuttCmxRxH/XptIloDklto4f5Zg0vnwnneY=";
   };
 
-  nativeBuildInputs = [ cmake ];
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    check
+  ];
   buildInputs = [ expat ];
 
-  postPatch = ''
-    sed -i 's/^SET.*$//' cmake/CMakeLists.txt
-  '';
-
   meta = with lib; {
     homepage = "https://github.com/libwbxml/libwbxml";
     description = "WBXML Library (aka libwbxml) contains a library and its associated tools to Parse, Encode and Handle WBXML documents";
     maintainers = with maintainers; [ mh ];
-    platforms = platforms.linux;
+    platforms = platforms.unix;
     license = licenses.lgpl21Plus;
   };
 }
