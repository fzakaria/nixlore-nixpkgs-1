From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.sounddevice: 0.5.0 -> 0.5.1
Date: Mon, 16 Sep 2024 09:21:24 +0000
Message-ID: <342258.patch.590380dc9dff@nixpkgs.nixlore.dev>
In-Reply-To: <342258@nixpkgs.nixlore.dev>
References: <342258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342258/commits/590380dc9dffa99d64efccb54b7a3a5837624d74
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/sounddevice/default.nix    |  4 ++--
 .../fix-portaudio-library-path.patch          | 21 +++++++++++--------
 2 files changed, 14 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/sounddevice/default.nix b/pkgs/development/python-modules/sounddevice/default.nix
index 61f1f822020c..f90e2f7a3064 100644
--- a/pkgs/development/python-modules/sounddevice/default.nix
+++ b/pkgs/development/python-modules/sounddevice/default.nix
@@ -13,13 +13,13 @@
 
 buildPythonPackage rec {
   pname = "sounddevice";
-  version = "0.5.0";
+  version = "0.5.1";
   pyproject = true;
   disabled = isPy27;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-DelSd2VLPUA9nBXe08bO3zB+myfMnOe9mVookdDJVa8=";
+    hash = "sha256-CcqZHa7ajOS+mskeFamoHI+B76a2laNIyRceoMFssEE=";
   };
 
   build-system = [ setuptools ];
diff --git a/pkgs/development/python-modules/sounddevice/fix-portaudio-library-path.patch b/pkgs/development/python-modules/sounddevice/fix-portaudio-library-path.patch
index a5761764fdbb..6ec399e25d5f 100644
--- a/pkgs/development/python-modules/sounddevice/fix-portaudio-library-path.patch
+++ b/pkgs/development/python-modules/sounddevice/fix-portaudio-library-path.patch
@@ -1,11 +1,11 @@
-diff --git i/sounddevice.py w/sounddevice.py
-index c7c1d62..aabcb12 100644
---- i/sounddevice.py
-+++ w/sounddevice.py
-@@ -58,29 +58,7 @@ from ctypes.util import find_library as _find_library
+diff --git a/sounddevice.py b/sounddevice.py
+index 0974289..2d56c28 100644
+--- a/sounddevice.py
++++ b/sounddevice.py
+@@ -58,32 +58,7 @@ from ctypes.util import find_library as _find_library
  from _sounddevice import ffi as _ffi
-
-
+ 
+ 
 -try:
 -    for _libname in (
 -            'portaudio',  # Default name on POSIX systems
@@ -22,7 +22,10 @@ index c7c1d62..aabcb12 100644
 -    if _platform.system() == 'Darwin':
 -        _libname = 'libportaudio.dylib'
 -    elif _platform.system() == 'Windows':
--        _libname = 'libportaudio' + _platform.architecture()[0] + '.dll'
+-        if 'SD_ENABLE_ASIO' in _os.environ:
+-            _libname = 'libportaudio' + _platform.architecture()[0] + '-asio.dll'
+-        else:
+-            _libname = 'libportaudio' + _platform.architecture()[0] + '.dll'
 -    else:
 -        raise
 -    import _sounddevice_data
@@ -30,6 +33,6 @@ index c7c1d62..aabcb12 100644
 -        next(iter(_sounddevice_data.__path__)), 'portaudio-binaries', _libname)
 -    _lib = _ffi.dlopen(_libname)
 +_lib = _ffi.dlopen('@portaudio@')
-
+ 
  _sampleformats = {
      'float32': _lib.paFloat32,
