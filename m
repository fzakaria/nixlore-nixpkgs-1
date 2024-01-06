From: "Yureka" <yuka@yuka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/20] openexr_2: remove
Date: Sat, 06 Jan 2024 03:19:47 +0000
Message-ID: <279061.patch.e029f1ec913b@nixpkgs.nixlore.dev>
In-Reply-To: <279061@nixpkgs.nixlore.dev>
References: <279061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279061/commits/e029f1ec913b153361e7fb0e921234005473b9c3
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/libraries/openexr/default.nix | 69 -------------------
 .../libraries/openexr/gcc-13.patch            | 25 -------
 pkgs/top-level/all-packages.nix               |  1 -
 3 files changed, 95 deletions(-)
 delete mode 100644 pkgs/development/libraries/openexr/default.nix
 delete mode 100644 pkgs/development/libraries/openexr/gcc-13.patch

diff --git a/pkgs/development/libraries/openexr/default.nix b/pkgs/development/libraries/openexr/default.nix
deleted file mode 100644
index 6d45ca33e982..000000000000
--- a/pkgs/development/libraries/openexr/default.nix
+++ /dev/null
@@ -1,69 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, zlib
-, ilmbase
-, fetchpatch
-, cmake
-}:
-
-stdenv.mkDerivation rec {
-  pname = "openexr";
-  version = "2.5.10";
-
-  outputs = [ "bin" "dev" "out" "doc" ];
-
-  src = fetchFromGitHub {
-    owner = "AcademySoftwareFoundation";
-    repo = "openexr";
-    rev = "v${version}";
-    hash = "sha256-xdC+T79ZQBx/XhuIXtP93Roj0N9lF+E65ReEKQ4kIsg=";
-  };
-
-  patches = [
-    (fetchpatch {
-      name = "CVE-2021-45942.patch";
-      url = "https://github.com/AcademySoftwareFoundation/openexr/commit/11cad77da87c4fa2aab7d58dd5339e254db7937e.patch";
-      stripLen = 4;
-      extraPrefix = "OpenEXR/IlmImf/";
-      sha256 = "1wa2jn6sa0n3phaqvklnlbgk1bz60y756ad4jk4d757pzpnannsy";
-    })
-    (fetchpatch {
-      name = "CVE-2021-3933.patch";
-      url = "https://github.com/AcademySoftwareFoundation/openexr/commit/5db6f7aee79e3e75e8c3780b18b28699614dd08e.patch";
-      stripLen = 4;
-      extraPrefix = "OpenEXR/IlmImf/";
-      sha256 = "sha256-DrpldpNgN5pWKzIuuPIrynGX3EpP8YhJlu+lLfNFGxQ=";
-    })
-
-    # GCC 13 fixes
-    ./gcc-13.patch
-  ];
-
-  postPatch = ''
-    # tests are determined to use /var/tmp on unix
-    find . -name tmpDir.h | while read -r f ; do
-      substituteInPlace $f --replace '/var/tmp' "$TMPDIR"
-    done
-    # On slower machines this test can take more than the default 1500 seconds
-    echo 'set_tests_properties(OpenEXR.IlmImf PROPERTIES TIMEOUT 3000)' >> OpenEXR/IlmImfTest/CMakeLists.txt
-  '';
-
-  cmakeFlags = [
-    "-DCMAKE_CTEST_ARGUMENTS=--timeout;3600"
-  ] ++ lib.optional stdenv.hostPlatform.isStatic "-DCMAKE_SKIP_RPATH=ON";
-
-  nativeBuildInputs = [ cmake ];
-  propagatedBuildInputs = [ ilmbase zlib ];
-
-  # https://github.com/AcademySoftwareFoundation/openexr/issues/1400
-  # https://github.com/AcademySoftwareFoundation/openexr/issues/1281
-  doCheck = !stdenv.isAarch32 && !stdenv.isi686;
-
-  meta = with lib; {
-    description = "A high dynamic-range (HDR) image file format";
-    homepage = "https://www.openexr.com/";
-    license = licenses.bsd3;
-    platforms = platforms.all;
-  };
-}
diff --git a/pkgs/development/libraries/openexr/gcc-13.patch b/pkgs/development/libraries/openexr/gcc-13.patch
deleted file mode 100644
index 6264a8df2433..000000000000
--- a/pkgs/development/libraries/openexr/gcc-13.patch
+++ /dev/null
@@ -1,25 +0,0 @@
-From 8aa103fe6e815514990e59708468eabc36f7f332 Mon Sep 17 00:00:00 2001
-From: =?UTF-8?q?=C3=A9clairevoyant?=
- <848000+eclairevoyant@users.noreply.github.com>
-Date: Fri, 5 Jan 2024 18:12:16 -0500
-Subject: [PATCH] gcc13
-
----
- OpenEXR/IlmImf/ImfTiledMisc.cpp | 1 +
- 1 file changed, 1 insertion(+)
-
-diff --git a/OpenEXR/IlmImf/ImfTiledMisc.cpp b/OpenEXR/IlmImf/ImfTiledMisc.cpp
-index 06ea3144..749537d4 100644
---- a/OpenEXR/IlmImf/ImfTiledMisc.cpp
-+++ b/OpenEXR/IlmImf/ImfTiledMisc.cpp
-@@ -46,6 +46,7 @@
- #include <ImfTileDescription.h>
- #include <algorithm>
- #include <limits>
-+#include <cstdint>
- 
- #include "ImfNamespace.h"
- 
--- 
-2.42.0
-
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 200fcfa96692..b49f93767b34 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24362,7 +24362,6 @@ with pkgs;
   imath = callPackage ../development/libraries/imath { };
 
   openexr = openexr_2;
-  openexr_2 = callPackage ../development/libraries/openexr { };
   openexr_3 = callPackage ../development/libraries/openexr/3.nix { };
 
   openexrid-unstable = callPackage ../development/libraries/openexrid-unstable { };
