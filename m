From: "Cameron Dart" <cdart2@illinois.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libiio: 0.24 -> 0.25
Date: Thu, 02 May 2024 00:55:41 +0000
Message-ID: <308402.patch.91bad5a0b485@nixpkgs.nixlore.dev>
In-Reply-To: <308402@nixpkgs.nixlore.dev>
References: <308402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308402/commits/91bad5a0b4852fdb85c85521d4452856e1adb75f
X-GitHub-Login: SkamDart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cmake-fix-libxml2-find-package.patch      | 12 +++----
 pkgs/development/libraries/libiio/default.nix |  6 ++--
 .../libiio/hardcode-library-path.patch        | 35 +++----------------
 3 files changed, 14 insertions(+), 39 deletions(-)

diff --git a/pkgs/development/libraries/libiio/cmake-fix-libxml2-find-package.patch b/pkgs/development/libraries/libiio/cmake-fix-libxml2-find-package.patch
index 034f6d32c7d1..432430f38b6a 100644
--- a/pkgs/development/libraries/libiio/cmake-fix-libxml2-find-package.patch
+++ b/pkgs/development/libraries/libiio/cmake-fix-libxml2-find-package.patch
@@ -1,13 +1,13 @@
-diff --color -ur a/CMakeLists.txt b/CMakeLists.txt
---- a/CMakeLists.txt	2022-06-02 02:57:01.503340155 +0300
-+++ b/CMakeLists.txt	2022-06-02 02:54:33.726941188 +0300
-@@ -378,7 +378,7 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 858cb239..50e6fac1 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -408,7 +408,7 @@ if (WITH_XML_BACKEND)
  	# So, try first to find the CMake module provided by libxml2 package, then fallback
  	# on the CMake's FindLibXml2.cmake module (which can lack some definition, especially
  	# in static build case).
--	find_package(LibXml2 QUIET NO_MODULE)
+-	find_package(LibXml2 QUIET NO_MODULE NO_SYSTEM_ENVIRONMENT_PATH)
 +	find_package(LibXml2 QUIET MODULE)
  	if(DEFINED LIBXML2_VERSION_STRING)
  		set(LIBXML2_FOUND ON)
  		set(LIBXML2_INCLUDE_DIR ${LIBXML2_INCLUDE_DIRS})
-Seulement dans b: good.patch
diff --git a/pkgs/development/libraries/libiio/default.nix b/pkgs/development/libraries/libiio/default.nix
index 8adc01512040..cdfe2af2fe36 100644
--- a/pkgs/development/libraries/libiio/default.nix
+++ b/pkgs/development/libraries/libiio/default.nix
@@ -17,7 +17,7 @@
 
 stdenv.mkDerivation rec {
   pname = "libiio";
-  version = "0.24";
+  version = "0.25";
 
   outputs = [ "out" "lib" "dev" ]
     ++ lib.optional pythonSupport "python";
@@ -26,7 +26,7 @@ stdenv.mkDerivation rec {
     owner = "analogdevicesinc";
     repo = "libiio";
     rev = "v${version}";
-    sha256 = "sha256-c5HsxCdp1cv5BGTQ/8dc8J893zk9ntbfAudLpqoQ1ow=";
+    sha256 = "sha256-s+5zuw3nAxnE8LVreCdrLGVrEUzzXmfIfPXW5iH6auM=";
   };
 
   # Revert after https://github.com/NixOS/nixpkgs/issues/125008 is
@@ -64,7 +64,7 @@ stdenv.mkDerivation rec {
 
   postPatch = ''
     substituteInPlace libiio.rules.cmakein \
-      --replace /bin/sh ${runtimeShell}
+      --replace-fail /bin/sh ${runtimeShell}
   '' + lib.optionalString pythonSupport ''
     # Hardcode path to the shared library into the bindings.
     sed "s#@libiio@#$lib/lib/libiio${stdenv.hostPlatform.extensions.sharedLibrary}#g" ${./hardcode-library-path.patch} | patch -p1
diff --git a/pkgs/development/libraries/libiio/hardcode-library-path.patch b/pkgs/development/libraries/libiio/hardcode-library-path.patch
index dad35851cdc6..5190593589c1 100644
--- a/pkgs/development/libraries/libiio/hardcode-library-path.patch
+++ b/pkgs/development/libraries/libiio/hardcode-library-path.patch
@@ -1,38 +1,13 @@
-diff --git a/bindings/python/iio.py b/bindings/python/iio.py
-index 5306daa..f8962ee 100644
---- a/bindings/python/iio.py
-+++ b/bindings/python/iio.py
-@@ -229,9 +229,9 @@ if "Windows" in _system():
-     _iiolib = "libiio.dll"
- else:
-     # Non-windows, possibly Posix system
--    _iiolib = "iio"
-+    _iiolib = "@libiio@"
- 
--_lib = _cdll(find_library(_iiolib), use_errno=True, use_last_error=True)
-+_lib = _cdll(_iiolib, use_errno=True, use_last_error=True)
- 
- _get_backends_count = _lib.iio_get_backends_count
- _get_backends_count.restype = c_uint
 diff --git a/bindings/python/setup.py.cmakein b/bindings/python/setup.py.cmakein
-index cd14e2e..516c409 100644
+index 33a4eb91..74cc50ab 100644
 --- a/bindings/python/setup.py.cmakein
 +++ b/bindings/python/setup.py.cmakein
-@@ -62,7 +62,7 @@ class InstallWrapper(install):
-             _iiolib = "libiio.dll"
-         else:
-             # Non-windows, possibly Posix system
--            _iiolib = "iio"
-+            _iiolib = "@libiio@"
+@@ -66,7 +66,7 @@ class InstallWrapper(install):
+ 
          try:
-             import os
  
-@@ -72,7 +72,7 @@ class InstallWrapper(install):
-                 fulllibpath = find_recursive(destdir, "libiio.so")
-                 _lib = _cdll(fulllibpath, use_errno=True, use_last_error=True)
-             else:
--                _lib = _cdll(find_library(_iiolib), use_errno=True, use_last_error=True)
-+                _lib = _cdll(_iiolib, use_errno=True, use_last_error=True)
+-            _lib = _cdll(fulllibpath, use_errno=True, use_last_error=True)
++            _lib = _cdll("@libiio@", use_errno=True, use_last_error=True)
              if not _lib._name:
                  raise OSError
          except OSError:
