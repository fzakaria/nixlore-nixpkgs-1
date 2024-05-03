From: "Ben Wolsieffer" <benwolsieffer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages: don't propagate build-platform cffi
Date: Fri, 03 May 2024 00:37:06 +0000
Message-ID: <308660.patch.aaac5bee160a@nixpkgs.nixlore.dev>
In-Reply-To: <308660@nixpkgs.nixlore.dev>
References: <308660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308660/commits/aaac5bee160a4dc3ea54697c1973802edba74296
X-GitHub-Login: jackwilsdon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cross-compilation. This had the unfortunate effect of making build-platform
cffi part of the runtime closure of all downstream packages.

On the other hand, it appears that it is not actually necessary to propagate
cffi to fix cross-compilation; instead it is enough to add it to
nativeBuildInputs.

This patch implements this change, while also reverting #200779 (my initial
attempt at fixing build-platform contamination in brotlicffi) and removing a
few other propagatedNativeBuildInputs that were unnecessarily added in #142301.

Co-Authored-By: Jack Wilsdon <jack+github@wilsdon.me>
---
 pkgs/development/python-modules/brotlicffi/default.nix     | 2 +-
 pkgs/development/python-modules/brotlipy/default.nix       | 2 +-
 pkgs/development/python-modules/cairosvg/default.nix       | 7 ++++---
 pkgs/development/python-modules/cmarkgfm/default.nix       | 2 +-
 .../python-modules/cmsis-pack-manager/default.nix          | 2 +-
 pkgs/development/python-modules/editdistance-s/default.nix | 2 +-
 pkgs/development/python-modules/fastpbkdf2/default.nix     | 2 +-
 pkgs/development/python-modules/liquidctl/default.nix      | 2 --
 pkgs/development/python-modules/miniaudio/default.nix      | 2 +-
 pkgs/development/python-modules/misaka/default.nix         | 2 +-
 pkgs/development/python-modules/prox-tv/default.nix        | 2 +-
 pkgs/development/python-modules/pycares/default.nix        | 2 +-
 pkgs/development/python-modules/pycmarkgfm/default.nix     | 2 +-
 pkgs/development/python-modules/pygit2/default.nix         | 4 +---
 pkgs/development/python-modules/pykeepass/default.nix      | 2 --
 pkgs/development/python-modules/pynacl/default.nix         | 7 ++++---
 pkgs/development/python-modules/python-olm/default.nix     | 2 +-
 pkgs/development/python-modules/pywayland/default.nix      | 6 ++++--
 pkgs/development/python-modules/pywlroots/default.nix      | 6 ++++--
 pkgs/development/python-modules/reflink/default.nix        | 2 +-
 pkgs/development/python-modules/smbus-cffi/default.nix     | 2 +-
 pkgs/development/python-modules/soundfile/default.nix      | 2 +-
 pkgs/development/python-modules/xcffib/default.nix         | 2 +-
 pkgs/development/python-modules/xkbcommon/default.nix      | 6 ++++--
 pkgs/development/python-modules/xpybutil/default.nix       | 2 +-
 pkgs/development/python-modules/zstandard/default.nix      | 2 +-
 26 files changed, 39 insertions(+), 37 deletions(-)

diff --git a/pkgs/development/python-modules/brotlicffi/default.nix b/pkgs/development/python-modules/brotlicffi/default.nix
index 53c0280b56b3..8735e66dd837 100644
--- a/pkgs/development/python-modules/brotlicffi/default.nix
+++ b/pkgs/development/python-modules/brotlicffi/default.nix
@@ -22,7 +22,7 @@ buildPythonPackage rec {
 
   buildInputs = [ brotli ];
 
-  propagatedNativeBuildInputs = [ cffi ];
+  nativeBuildInputs = [ cffi ];
 
   propagatedBuildInputs = [ cffi ];
 
diff --git a/pkgs/development/python-modules/brotlipy/default.nix b/pkgs/development/python-modules/brotlipy/default.nix
index 0c8a0ba0e166..c18938a0ea87 100644
--- a/pkgs/development/python-modules/brotlipy/default.nix
+++ b/pkgs/development/python-modules/brotlipy/default.nix
@@ -25,7 +25,7 @@ buildPythonPackage rec {
 
   build-system = [ setuptools ];
 
-  propagatedNativeBuildInputs = [ cffi ];
+  nativeBuildInputs = [ cffi ];
 
   dependencies = [
     cffi
diff --git a/pkgs/development/python-modules/cairosvg/default.nix b/pkgs/development/python-modules/cairosvg/default.nix
index 0d81670d4493..c0b24044e2e1 100644
--- a/pkgs/development/python-modules/cairosvg/default.nix
+++ b/pkgs/development/python-modules/cairosvg/default.nix
@@ -22,7 +22,10 @@ buildPythonPackage rec {
     hash = "sha256-QyUx1yNHKRuanr+2d3AmtgdWP9hxnEbudC2wrvcnG6A=";
   };
 
-  nativeBuildInputs = [ setuptools ];
+  nativeBuildInputs = [
+    cairocffi
+    setuptools
+  ];
 
   propagatedBuildInputs = [
     cairocffi
@@ -32,8 +35,6 @@ buildPythonPackage rec {
     tinycss2
   ];
 
-  propagatedNativeBuildInputs = [ cairocffi ];
-
   nativeCheckInputs = [ pytestCheckHook ];
 
   postPatch = ''
diff --git a/pkgs/development/python-modules/cmarkgfm/default.nix b/pkgs/development/python-modules/cmarkgfm/default.nix
index 23a38b8377e3..2393c1fbfbad 100644
--- a/pkgs/development/python-modules/cmarkgfm/default.nix
+++ b/pkgs/development/python-modules/cmarkgfm/default.nix
@@ -19,7 +19,7 @@ buildPythonPackage rec {
     hash = "sha256-ogjBcm4SujhRJc7yxtN1xBxd6kzCZzp3r3ErHb8HTpA=";
   };
 
-  propagatedNativeBuildInputs = [ cffi ];
+  nativeBuildInputs = [ cffi ];
 
   propagatedBuildInputs = [ cffi ];
 
diff --git a/pkgs/development/python-modules/cmsis-pack-manager/default.nix b/pkgs/development/python-modules/cmsis-pack-manager/default.nix
index c1ce182aa6c5..9ed37e5379b1 100644
--- a/pkgs/development/python-modules/cmsis-pack-manager/default.nix
+++ b/pkgs/development/python-modules/cmsis-pack-manager/default.nix
@@ -33,10 +33,10 @@ buildPythonPackage rec {
   };
 
   nativeBuildInputs = [
+    cffi
     rustPlatform.cargoSetupHook
     rustPlatform.maturinBuildHook
   ];
-  propagatedNativeBuildInputs = [ cffi ];
   buildInputs = [
     libiconv
   ] ++ lib.optional stdenv.hostPlatform.isDarwin darwin.apple_sdk.frameworks.Security;
diff --git a/pkgs/development/python-modules/editdistance-s/default.nix b/pkgs/development/python-modules/editdistance-s/default.nix
index e0ae8a91703d..0a317804ebb1 100644
--- a/pkgs/development/python-modules/editdistance-s/default.nix
+++ b/pkgs/development/python-modules/editdistance-s/default.nix
@@ -18,7 +18,7 @@ buildPythonPackage rec {
     sha256 = "0w2qd5b6a3c3ahd0xy9ykq4wzqk0byqwdqrr26dyn8j2425j46lg";
   };
 
-  propagatedNativeBuildInputs = [ cffi ];
+  nativeBuildInputs = [ cffi ];
 
   propagatedBuildInputs = [ cffi ];
 
diff --git a/pkgs/development/python-modules/fastpbkdf2/default.nix b/pkgs/development/python-modules/fastpbkdf2/default.nix
index 2d6d68a3842d..bf19128e4504 100644
--- a/pkgs/development/python-modules/fastpbkdf2/default.nix
+++ b/pkgs/development/python-modules/fastpbkdf2/default.nix
@@ -22,12 +22,12 @@ buildPythonPackage rec {
   };
 
   buildInputs = [ openssl ];
+  nativeBuildInputs = [ cffi ];
   nativeCheckInputs = [ pytest ];
   propagatedBuildInputs = [
     cffi
     six
   ];
-  propagatedNativeBuildInputs = [ cffi ];
 
   meta = with lib; {
     homepage = "https://github.com/Ayrx/python-fastpbkdf2";
diff --git a/pkgs/development/python-modules/liquidctl/default.nix b/pkgs/development/python-modules/liquidctl/default.nix
index 8a19dd65e6e2..d37baa8fd08c 100644
--- a/pkgs/development/python-modules/liquidctl/default.nix
+++ b/pkgs/development/python-modules/liquidctl/default.nix
@@ -59,8 +59,6 @@ buildPythonPackage rec {
     pillow
   ];
 
-  propagatedNativeBuildInputs = [ smbus-cffi ];
-
   outputs = [
     "out"
     "man"
diff --git a/pkgs/development/python-modules/miniaudio/default.nix b/pkgs/development/python-modules/miniaudio/default.nix
index 0f86ee525000..1b961615393f 100644
--- a/pkgs/development/python-modules/miniaudio/default.nix
+++ b/pkgs/development/python-modules/miniaudio/default.nix
@@ -50,7 +50,7 @@ buildPythonPackage rec {
     CoreAudio
   ];
 
-  propagatedNativeBuildInputs = [ cffi ];
+  nativeBuildInputs = [ cffi ];
   dependencies = [ cffi ];
 
   nativeCheckInputs = [ pytestCheckHook ];
diff --git a/pkgs/development/python-modules/misaka/default.nix b/pkgs/development/python-modules/misaka/default.nix
index 11ac651828a5..61026d973bf3 100644
--- a/pkgs/development/python-modules/misaka/default.nix
+++ b/pkgs/development/python-modules/misaka/default.nix
@@ -14,7 +14,7 @@ buildPythonPackage rec {
     sha256 = "1mzc29wwyhyardclj1vg2xsfdibg2lzb7f1azjcxi580ama55wv2";
   };
 
-  propagatedNativeBuildInputs = [ cffi ];
+  nativeBuildInputs = [ cffi ];
 
   propagatedBuildInputs = [ cffi ];
 
diff --git a/pkgs/development/python-modules/prox-tv/default.nix b/pkgs/development/python-modules/prox-tv/default.nix
index ee2862361081..1e75d79c8cc3 100644
--- a/pkgs/development/python-modules/prox-tv/default.nix
+++ b/pkgs/development/python-modules/prox-tv/default.nix
@@ -35,7 +35,7 @@ buildPythonPackage {
     lapack
   ];
 
-  propagatedNativeBuildInputs = [ cffi ];
+  nativeBuildInputs = [ cffi ];
 
   enableParallelBuilding = true;
 
diff --git a/pkgs/development/python-modules/pycares/default.nix b/pkgs/development/python-modules/pycares/default.nix
index e973ff42cdcb..6566030f8eb7 100644
--- a/pkgs/development/python-modules/pycares/default.nix
+++ b/pkgs/development/python-modules/pycares/default.nix
@@ -29,7 +29,7 @@ buildPythonPackage rec {
     idna
   ];
 
-  propagatedNativeBuildInputs = [ cffi ];
+  nativeBuildInputs = [ cffi ];
 
   # Requires network access
   doCheck = false;
diff --git a/pkgs/development/python-modules/pycmarkgfm/default.nix b/pkgs/development/python-modules/pycmarkgfm/default.nix
index 41aedf437fcf..7eb48c61c9d6 100644
--- a/pkgs/development/python-modules/pycmarkgfm/default.nix
+++ b/pkgs/development/python-modules/pycmarkgfm/default.nix
@@ -18,7 +18,7 @@ buildPythonPackage rec {
     hash = "sha256-oPklCB54aHn33ewTiSlXgx38T0RzLure5OzGuFwsLNo=";
   };
 
-  propagatedNativeBuildInputs = [ cffi ];
+  nativeBuildInputs = [ cffi ];
 
   propagatedBuildInputs = [ cffi ];
 
diff --git a/pkgs/development/python-modules/pygit2/default.nix b/pkgs/development/python-modules/pygit2/default.nix
index f9310c711e5f..c9db502afd22 100644
--- a/pkgs/development/python-modules/pygit2/default.nix
+++ b/pkgs/development/python-modules/pygit2/default.nix
@@ -30,7 +30,7 @@ buildPythonPackage rec {
     export DYLD_LIBRARY_PATH="${libgit2}/lib"
   '';
 
-  nativeBuildInputs = [ setuptools ];
+  nativeBuildInputs = [ setuptools ] ++ lib.optionals (!isPyPy) [ cffi ];
 
   buildInputs = [ libgit2 ];
 
@@ -39,8 +39,6 @@ buildPythonPackage rec {
     pycparser
   ] ++ lib.optionals (!isPyPy) [ cffi ];
 
-  propagatedNativeBuildInputs = lib.optionals (!isPyPy) [ cffi ];
-
   nativeCheckInputs = [ pytestCheckHook ];
 
   disabledTestPaths = [
diff --git a/pkgs/development/python-modules/pykeepass/default.nix b/pkgs/development/python-modules/pykeepass/default.nix
index b6bac1517114..078ef130370e 100644
--- a/pkgs/development/python-modules/pykeepass/default.nix
+++ b/pkgs/development/python-modules/pykeepass/default.nix
@@ -32,8 +32,6 @@ buildPythonPackage rec {
     pycryptodomex
   ];
 
-  propagatedNativeBuildInputs = [ argon2-cffi ];
-
   nativeCheckInputs = [
     pyotp
     unittestCheckHook
diff --git a/pkgs/development/python-modules/pynacl/default.nix b/pkgs/development/python-modules/pynacl/default.nix
index cc610d62e388..fd86345cb864 100644
--- a/pkgs/development/python-modules/pynacl/default.nix
+++ b/pkgs/development/python-modules/pynacl/default.nix
@@ -27,12 +27,13 @@ buildPythonPackage rec {
     sha256 = "8ac7448f09ab85811607bdd21ec2464495ac8b7c66d146bf545b0f08fb9220ba";
   };
 
-  nativeBuildInputs = [ sphinxHook ];
+  nativeBuildInputs = [
+    cffi
+    sphinxHook
+  ];
 
   buildInputs = [ libsodium ];
 
-  propagatedNativeBuildInputs = [ cffi ];
-
   propagatedBuildInputs = [ cffi ];
 
   nativeCheckInputs = [
diff --git a/pkgs/development/python-modules/python-olm/default.nix b/pkgs/development/python-modules/python-olm/default.nix
index 642af55ed786..c4201e8cd9fd 100644
--- a/pkgs/development/python-modules/python-olm/default.nix
+++ b/pkgs/development/python-modules/python-olm/default.nix
@@ -28,7 +28,7 @@ buildPythonPackage {
     future
   ];
 
-  propagatedNativeBuildInputs = [ cffi ];
+  nativeBuildInputs = [ cffi ];
 
   pythonImportsCheck = [ "olm" ];
 
diff --git a/pkgs/development/python-modules/pywayland/default.nix b/pkgs/development/python-modules/pywayland/default.nix
index 4dc2fb89330d..6771498ba951 100644
--- a/pkgs/development/python-modules/pywayland/default.nix
+++ b/pkgs/development/python-modules/pywayland/default.nix
@@ -21,8 +21,10 @@ buildPythonPackage rec {
   };
 
   depsBuildBuild = [ pkg-config ];
-  nativeBuildInputs = [ wayland-scanner ];
-  propagatedNativeBuildInputs = [ cffi ];
+  nativeBuildInputs = [
+    cffi
+    wayland-scanner
+  ];
   buildInputs = [ wayland ];
   propagatedBuildInputs = [ cffi ];
   nativeCheckInputs = [ pytestCheckHook ];
diff --git a/pkgs/development/python-modules/pywlroots/default.nix b/pkgs/development/python-modules/pywlroots/default.nix
index 2e2d887b4c79..1f22119ad262 100644
--- a/pkgs/development/python-modules/pywlroots/default.nix
+++ b/pkgs/development/python-modules/pywlroots/default.nix
@@ -31,8 +31,10 @@ buildPythonPackage rec {
     hash = "sha256-cssr4UBIwMvInM8bV4YwE6mXf9USSMMAzMcgAefEPbs=";
   };
 
-  nativeBuildInputs = [ pkg-config ];
-  propagatedNativeBuildInputs = [ cffi ];
+  nativeBuildInputs = [
+    cffi
+    pkg-config
+  ];
   buildInputs = [
     libinput
     libxkbcommon
diff --git a/pkgs/development/python-modules/reflink/default.nix b/pkgs/development/python-modules/reflink/default.nix
index feb533ee69f0..9ea5c780cfbe 100644
--- a/pkgs/development/python-modules/reflink/default.nix
+++ b/pkgs/development/python-modules/reflink/default.nix
@@ -18,7 +18,7 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [ cffi ];
 
-  propagatedNativeBuildInputs = [ cffi ];
+  nativeBuildInputs = [ cffi ];
 
   nativeCheckInputs = [ pytestCheckHook ];
 
diff --git a/pkgs/development/python-modules/smbus-cffi/default.nix b/pkgs/development/python-modules/smbus-cffi/default.nix
index 7d76327862c9..949a8e979e00 100644
--- a/pkgs/development/python-modules/smbus-cffi/default.nix
+++ b/pkgs/development/python-modules/smbus-cffi/default.nix
@@ -27,7 +27,7 @@ buildPythonPackage rec {
     })
   ];
 
-  propagatedNativeBuildInputs = [ cffi ];
+  nativeBuildInputs = [ cffi ];
 
   propagatedBuildInputs = [ cffi ];
 
diff --git a/pkgs/development/python-modules/soundfile/default.nix b/pkgs/development/python-modules/soundfile/default.nix
index 3e421ab2ac86..26ecff9081a6 100644
--- a/pkgs/development/python-modules/soundfile/default.nix
+++ b/pkgs/development/python-modules/soundfile/default.nix
@@ -29,12 +29,12 @@ buildPythonPackage rec {
   '';
 
   nativeCheckInputs = [ pytestCheckHook ];
+  nativeBuildInputs = [ cffi ];
   propagatedBuildInputs = [
     numpy
     libsndfile
     cffi
   ];
-  propagatedNativeBuildInputs = [ cffi ];
 
   meta = {
     description = "Audio library based on libsndfile, CFFI and NumPy";
diff --git a/pkgs/development/python-modules/xcffib/default.nix b/pkgs/development/python-modules/xcffib/default.nix
index 63e96858b658..cad29acbca2f 100644
--- a/pkgs/development/python-modules/xcffib/default.nix
+++ b/pkgs/development/python-modules/xcffib/default.nix
@@ -25,7 +25,7 @@ buildPythonPackage rec {
     sed -e 's,ffi\.dlopen(,&"${xorg.libxcb.out}/lib/" + ,' -i xcffib/__init__.py
   '';
 
-  propagatedNativeBuildInputs = [ cffi ];
+  nativeBuildInputs = [ cffi ];
 
   propagatedBuildInputs = [ cffi ];
 
diff --git a/pkgs/development/python-modules/xkbcommon/default.nix b/pkgs/development/python-modules/xkbcommon/default.nix
index 5d5ce9430959..485018e827ce 100644
--- a/pkgs/development/python-modules/xkbcommon/default.nix
+++ b/pkgs/development/python-modules/xkbcommon/default.nix
@@ -19,8 +19,10 @@ buildPythonPackage rec {
     hash = "sha256-rBdICNv2HTXZ2oBL8zuqx0vG8r4MEIWUrpPHnNFd3DY=";
   };
 
-  nativeBuildInputs = [ pkg-config ];
-  propagatedNativeBuildInputs = [ cffi ];
+  nativeBuildInputs = [
+    cffi
+    pkg-config
+  ];
   buildInputs = [ libxkbcommon ];
   propagatedBuildInputs = [ cffi ];
   nativeCheckInputs = [ pytestCheckHook ];
diff --git a/pkgs/development/python-modules/xpybutil/default.nix b/pkgs/development/python-modules/xpybutil/default.nix
index 631cf33a77c2..3c64761e44a9 100644
--- a/pkgs/development/python-modules/xpybutil/default.nix
+++ b/pkgs/development/python-modules/xpybutil/default.nix
@@ -25,7 +25,7 @@ buildPythonPackage rec {
     xcffib
   ];
 
-  propagatedNativeBuildInputs = [ xcffib ];
+  nativeBuildInputs = [ xcffib ];
 
   # no tests
   doCheck = false;
diff --git a/pkgs/development/python-modules/zstandard/default.nix b/pkgs/development/python-modules/zstandard/default.nix
index e902ea024198..5476dabe176b 100644
--- a/pkgs/development/python-modules/zstandard/default.nix
+++ b/pkgs/development/python-modules/zstandard/default.nix
@@ -19,7 +19,7 @@ buildPythonPackage rec {
     hash = "sha256-stjGLQjnJV9o96dAuuhbPJuOVGa6qcv39X8c3grGvAk=";
   };
 
-  propagatedNativeBuildInputs = [ cffi ];
+  nativeBuildInputs = [ cffi ];
 
   propagatedBuildInputs = [ cffi ];
 
