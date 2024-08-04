From: "Albert Safin" <xzfcpw@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] libcutl: modernize
Date: Sun, 04 Aug 2024 14:39:02 +0000
Message-ID: <332257.patch.e27beb11bb75@nixpkgs.nixlore.dev>
In-Reply-To: <332257@nixpkgs.nixlore.dev>
References: <332257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332257/commits/e27beb11bb75d45689b449bf7bddc6b157a3f530
X-GitHub-Login: xzfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libcutl/package.nix | 48 +++++++++++++++--------------
 1 file changed, 25 insertions(+), 23 deletions(-)

diff --git a/pkgs/by-name/li/libcutl/package.nix b/pkgs/by-name/li/libcutl/package.nix
index f514d3c00a68..9e3edb91e714 100644
--- a/pkgs/by-name/li/libcutl/package.nix
+++ b/pkgs/by-name/li/libcutl/package.nix
@@ -1,34 +1,36 @@
-{ lib, gccStdenv, fetchurl, xercesc }:
+{
+  fetchurl,
+  gccStdenv,
+  lib,
+  xercesc,
+}:
 
-let
-  stdenv = gccStdenv;
-in
-stdenv.mkDerivation rec {
+gccStdenv.mkDerivation (finalAttrs: {
   pname = "libcutl";
   version = "1.10.0";
 
-  meta = with lib; {
-    description = "C++ utility library from Code Synthesis";
-    longDescription = ''
-        libcutl is a C++ utility library.
-        It contains a collection of generic and independent components such as
-        meta-programming tests, smart pointers, containers, compiler building blocks, etc.
-    '';
-    homepage = "https://codesynthesis.com/projects/libcutl/";
-    changelog = "https://git.codesynthesis.com/cgit/libcutl/libcutl/plain/NEWS?h=${version}";
-    platforms = platforms.all;
-    maintainers = [ ];
-    license = licenses.mit;
-  };
-
-  majmin = builtins.head ( builtins.match "([[:digit:]]\\.[[:digit:]]+).*" "${version}" );
   src = fetchurl {
-    url = "https://codesynthesis.com/download/${pname}/${majmin}/${pname}-${version}.tar.bz2";
-    sha256 = "070j2x02m4gm1fn7gnymrkbdxflgzxwl7m96aryv8wp3f3366l8j";
+    url = "https://codesynthesis.com/download/libcutl/${lib.versions.majorMinor finalAttrs.version}/libcutl-${finalAttrs.version}.tar.bz2";
+    hash = "sha256-ElFjxnDjcrR9VibVQ3n/j7re1szV23esC/WRKkAXEhw=";
   };
 
   buildInputs = [ xercesc ];
+
   enableParallelBuilding = true;
 
   env.NIX_CFLAGS_COMPILE = toString [ "-std=c++14" ];
-}
+
+  meta = {
+    description = "C++ utility library from Code Synthesis";
+    longDescription = ''
+      libcutl is a C++ utility library.
+      It contains a collection of generic and independent components such as
+      meta-programming tests, smart pointers, containers, compiler building blocks, etc.
+    '';
+    homepage = "https://codesynthesis.com/projects/libcutl/";
+    changelog = "https://git.codesynthesis.com/cgit/libcutl/libcutl/plain/NEWS?h=${finalAttrs.version}";
+    platforms = lib.platforms.all;
+    maintainers = [ ];
+    license = lib.licenses.mit;
+  };
+})
