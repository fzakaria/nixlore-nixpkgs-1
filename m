From: "Albert Safin" <xzfcpw@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] libcutl: move to by-name
Date: Sun, 04 Aug 2024 14:39:01 +0000
Message-ID: <332257.patch.ac33384e6ba5@nixpkgs.nixlore.dev>
In-Reply-To: <332257@nixpkgs.nixlore.dev>
References: <332257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332257/commits/ac33384e6ba5623f59c8ad509da604ca4a9e7def
X-GitHub-Login: xzfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libcutl/package.nix           | 34 +++++++++++++++++++
 .../development/libraries/libcutl/default.nix | 34 -------------------
 pkgs/top-level/all-packages.nix               |  2 --
 3 files changed, 34 insertions(+), 36 deletions(-)
 create mode 100644 pkgs/by-name/li/libcutl/package.nix
 delete mode 100644 pkgs/development/libraries/libcutl/default.nix

diff --git a/pkgs/by-name/li/libcutl/package.nix b/pkgs/by-name/li/libcutl/package.nix
new file mode 100644
index 000000000000..f514d3c00a68
--- /dev/null
+++ b/pkgs/by-name/li/libcutl/package.nix
@@ -0,0 +1,34 @@
+{ lib, gccStdenv, fetchurl, xercesc }:
+
+let
+  stdenv = gccStdenv;
+in
+stdenv.mkDerivation rec {
+  pname = "libcutl";
+  version = "1.10.0";
+
+  meta = with lib; {
+    description = "C++ utility library from Code Synthesis";
+    longDescription = ''
+        libcutl is a C++ utility library.
+        It contains a collection of generic and independent components such as
+        meta-programming tests, smart pointers, containers, compiler building blocks, etc.
+    '';
+    homepage = "https://codesynthesis.com/projects/libcutl/";
+    changelog = "https://git.codesynthesis.com/cgit/libcutl/libcutl/plain/NEWS?h=${version}";
+    platforms = platforms.all;
+    maintainers = [ ];
+    license = licenses.mit;
+  };
+
+  majmin = builtins.head ( builtins.match "([[:digit:]]\\.[[:digit:]]+).*" "${version}" );
+  src = fetchurl {
+    url = "https://codesynthesis.com/download/${pname}/${majmin}/${pname}-${version}.tar.bz2";
+    sha256 = "070j2x02m4gm1fn7gnymrkbdxflgzxwl7m96aryv8wp3f3366l8j";
+  };
+
+  buildInputs = [ xercesc ];
+  enableParallelBuilding = true;
+
+  env.NIX_CFLAGS_COMPILE = toString [ "-std=c++14" ];
+}
diff --git a/pkgs/development/libraries/libcutl/default.nix b/pkgs/development/libraries/libcutl/default.nix
deleted file mode 100644
index f514d3c00a68..000000000000
--- a/pkgs/development/libraries/libcutl/default.nix
+++ /dev/null
@@ -1,34 +0,0 @@
-{ lib, gccStdenv, fetchurl, xercesc }:
-
-let
-  stdenv = gccStdenv;
-in
-stdenv.mkDerivation rec {
-  pname = "libcutl";
-  version = "1.10.0";
-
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
-  src = fetchurl {
-    url = "https://codesynthesis.com/download/${pname}/${majmin}/${pname}-${version}.tar.bz2";
-    sha256 = "070j2x02m4gm1fn7gnymrkbdxflgzxwl7m96aryv8wp3f3366l8j";
-  };
-
-  buildInputs = [ xercesc ];
-  enableParallelBuilding = true;
-
-  env.NIX_CFLAGS_COMPILE = toString [ "-std=c++14" ];
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8c1fc93249ff..68e6765cf2c6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21520,8 +21520,6 @@ with pkgs;
 
   libcue = callPackage ../development/libraries/libcue { };
 
-  libcutl = callPackage ../development/libraries/libcutl { };
-
   libcxxrt = callPackage ../development/libraries/libcxxrt {
     stdenv = if stdenv.hostPlatform.useLLVM or false
              then overrideCC stdenv buildPackages.llvmPackages.tools.clangNoLibcxx
