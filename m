From: "Kat Inskip" <kat@inskip.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/19] python3Packages.cpycppyy: fix build failures on darwin
Date: Tue, 28 Jan 2025 10:32:32 +0000
Message-ID: <377524.patch.38335bd4f043@nixpkgs.nixlore.dev>
In-Reply-To: <377524@nixpkgs.nixlore.dev>
References: <377524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377524/commits/38335bd4f04349f88a107d104e14e9c83da977af
X-GitHub-Login: kittywitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cppyy-backend/backend-setup.patch         | 28 ++++++++++++++++---
 .../python-modules/cppyy-backend/default.nix  |  4 +++
 .../cppyy-cling/cling-setup.patch             | 13 +++++++++
 .../python-modules/cppyy-cling/default.nix    | 17 ++++++++++-
 .../python-modules/cpycppyy/default.nix       |  2 +-
 5 files changed, 58 insertions(+), 6 deletions(-)
 create mode 100644 pkgs/development/python-modules/cppyy-cling/cling-setup.patch

diff --git a/pkgs/development/python-modules/cppyy-backend/backend-setup.patch b/pkgs/development/python-modules/cppyy-backend/backend-setup.patch
index 5d247eb86602..65b2269a477f 100644
--- a/pkgs/development/python-modules/cppyy-backend/backend-setup.patch
+++ b/pkgs/development/python-modules/cppyy-backend/backend-setup.patch
@@ -1,17 +1,17 @@
 diff --git a/clingwrapper/setup.py b/clingwrapper/setup.py
-index f94d93a..1566b9e 100755
+index f94d93a..8135b26 100755
 --- a/clingwrapper/setup.py
 +++ b/clingwrapper/setup.py
 @@ -53,17 +53,10 @@ def _get_config_exec():
      return [sys.executable, '-m', 'cppyy_backend._cling_config']
-
+ 
  def get_include_path():
 -    config_exec_args = _get_config_exec()
 -    config_exec_args.append('--incdir')
 -    cli_arg = subprocess.check_output(config_exec_args)
 -    return cli_arg.decode("utf-8").strip()
 +    %includes_placeholder%
-
+ 
  def get_cflags():
 -    config_exec_args = _get_config_exec()
 -    config_exec_args.append('--auxcflags')
@@ -19,6 +19,26 @@ index f94d93a..1566b9e 100755
 -    return cli_arg.decode("utf-8").strip()
 -
 +    %cflags_placeholder%
-
+ 
  #
  # customized commands
+@@ -140,19 +133,6 @@ cmdclass = {
+         #'clean': my_clean,
+         'install': my_install }
+ 
+-if has_wheel:
+-    class my_bdist_wheel(_bdist_wheel):
+-        def finalize_options(self):
+-         # this is a universal, but platform-specific package; a combination
+-         # that wheel does not recognize, thus simply fool it
+-            from distutils.util import get_platform
+-            self.plat_name = get_platform()
+-            self.universal = True
+-            _bdist_wheel.finalize_options(self)
+-            self.root_is_pure = True
+-    cmdclass['bdist_wheel'] = my_bdist_wheel
+-
+-
+ setup(
+     name='cppyy-backend',
+     description='C/C++ wrapper for Cling',
diff --git a/pkgs/development/python-modules/cppyy-backend/default.nix b/pkgs/development/python-modules/cppyy-backend/default.nix
index e9b49e36eba2..e751f61e7844 100644
--- a/pkgs/development/python-modules/cppyy-backend/default.nix
+++ b/pkgs/development/python-modules/cppyy-backend/default.nix
@@ -35,14 +35,18 @@ buildPythonPackage rec {
   propagatedBuildInputs = [ cppyy-cling ];
 
   configurePhase = ''
+    runHook preConfigure
     cd clingwrapper
     sed -i "s|%includes_placeholder%|return '\${cppyy-cling}/${python.sitePackages}/cppyy_backend/include'|" setup.py
     sed -i "s|%cflags_placeholder%|return '${lib.optionalString stdenv.hostPlatform.isLinux "-pthread"} -std=c++2a'|" setup.py
+    runHook postConfigure
   '';
 
   installPhase = ''
+    runHook preInstall
     mkdir -p $out
     env PIP_PREFIX=$out pip install dist/*.whl --no-use-pep517 --no-deps
+    runHook postInstall
   '';
 
   dontUseCmakeConfigure = true;
diff --git a/pkgs/development/python-modules/cppyy-cling/cling-setup.patch b/pkgs/development/python-modules/cppyy-cling/cling-setup.patch
new file mode 100644
index 000000000000..43204ae96968
--- /dev/null
+++ b/pkgs/development/python-modules/cppyy-cling/cling-setup.patch
@@ -0,0 +1,13 @@
+diff --git a/source/cling/setup.py b/source/cling/setup.py
+index d43f9b1..77c013e 100755
+--- a/source/cling/setup.py
++++ b/source/cling/setup.py
+@@ -149,7 +149,7 @@ class my_cmake_build(_build):
+ 
+         CMAKE_COMMAND = ['cmake', srcdir, '-Wno-dev',
+                 stdcxx, '-DLLVM_ENABLE_TERMINFO=0', '-DLLVM_ENABLE_ASSERTIONS=0',
+-                '-Dminimal=ON', '-Dbuiltin_cling=ON', '-Druntime_cxxmodules=OFF', '-Dbuiltin_zlib=ON']
++                '-Dminimal=ON', '-Dbuiltin_cling=ON', '-Druntime_cxxmodules=OFF', '-Dbuiltin_zlib=OFF']
+         if 'darwin' in sys.platform:
+             CMAKE_COMMAND.append('-Dlibcxx=ON')
+         CMAKE_COMMAND.append('-DCMAKE_BUILD_TYPE='+get_build_type())
diff --git a/pkgs/development/python-modules/cppyy-cling/default.nix b/pkgs/development/python-modules/cppyy-cling/default.nix
index de844fd1fda9..8871b72b925c 100644
--- a/pkgs/development/python-modules/cppyy-cling/default.nix
+++ b/pkgs/development/python-modules/cppyy-cling/default.nix
@@ -2,9 +2,14 @@
   lib,
   fetchFromGitHub,
   fetchurl,
+  zlib,
   cmake,
+  pkg-config,
   setuptools,
+  darwin,
   buildPythonPackage,
+  clang-tools,
+  stdenv,
   rootVersion ? "6.32.08",
 }:
 buildPythonPackage rec {
@@ -38,7 +43,17 @@ buildPythonPackage rec {
     setuptools
   ];
 
-  patchPhase = ''
+  buildInputs = [
+    zlib
+  ] ++ (lib.optionals stdenv.hostPlatform.isDarwin [
+    darwin.DarwinTools
+  ]);
+
+  patches = [
+    ./cling-setup.patch
+  ];
+
+  postPatch = ''
     # facilitate generation of compiledata.h
     patchShebangs source/cling/src/build/unix/compiledata.sh
 
diff --git a/pkgs/development/python-modules/cpycppyy/default.nix b/pkgs/development/python-modules/cpycppyy/default.nix
index 06ab44153bfd..db01661a5496 100644
--- a/pkgs/development/python-modules/cpycppyy/default.nix
+++ b/pkgs/development/python-modules/cpycppyy/default.nix
@@ -57,7 +57,7 @@ buildPythonPackage rec {
   postInstall = ''
     cmake ../${pname}-${version}
     make
-    cp libcppyy${stdenv.hostPlatform.extensions.sharedLibrary} $out/${python3.sitePackages}/
+    cp libcppyy.so $out/${python3.sitePackages}/
   '';
 
   meta = with lib; {
