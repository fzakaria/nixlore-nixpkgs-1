From: "Yaroslav Bolyukin" <iam@lach.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] openai-triton: 2.1.0 -> 2.2.0
Date: Sun, 03 Mar 2024 11:51:25 +0000
Message-ID: <292996.patch.c540b19133c0@nixpkgs.nixlore.dev>
In-Reply-To: <292996@nixpkgs.nixlore.dev>
References: <292996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292996/commits/c540b19133c098ca168b81acdef01cae16003f7e
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../0000-dont-download-ptxas.patch            | 15 ------
 ...ble-version-key-for-non-cuda-targets.patch | 27 ----------
 .../python-modules/openai-triton/default.nix  | 52 +++++++++----------
 3 files changed, 26 insertions(+), 68 deletions(-)
 delete mode 100644 pkgs/development/python-modules/openai-triton/0000-dont-download-ptxas.patch
 delete mode 100644 pkgs/development/python-modules/openai-triton/0001-ptxas-disable-version-key-for-non-cuda-targets.patch

diff --git a/pkgs/development/python-modules/openai-triton/0000-dont-download-ptxas.patch b/pkgs/development/python-modules/openai-triton/0000-dont-download-ptxas.patch
deleted file mode 100644
index d31a4798af05..000000000000
--- a/pkgs/development/python-modules/openai-triton/0000-dont-download-ptxas.patch
+++ /dev/null
@@ -1,15 +0,0 @@
-diff --git a/python/setup.py b/python/setup.py
-index 18764ec13..b3bb5b60a 100644
---- a/python/setup.py
-+++ b/python/setup.py
-@@ -269,10 +269,6 @@ class CMakeBuild(build_ext):
-         subprocess.check_call(["cmake", self.base_dir] + cmake_args, cwd=cmake_dir, env=env)
-         subprocess.check_call(["cmake", "--build", "."] + build_args, cwd=cmake_dir)
- 
--
--download_and_copy_ptxas()
--
--
- setup(
-     name="triton",
-     version="2.1.0",
diff --git a/pkgs/development/python-modules/openai-triton/0001-ptxas-disable-version-key-for-non-cuda-targets.patch b/pkgs/development/python-modules/openai-triton/0001-ptxas-disable-version-key-for-non-cuda-targets.patch
deleted file mode 100644
index 3941d54b8b37..000000000000
--- a/pkgs/development/python-modules/openai-triton/0001-ptxas-disable-version-key-for-non-cuda-targets.patch
+++ /dev/null
@@ -1,27 +0,0 @@
-From 10f3d49aa6084d1b9b9624017cce7df106b9fb7e Mon Sep 17 00:00:00 2001
-From: Yaroslav Bolyukin <iam@lach.pw>
-Date: Tue, 6 Feb 2024 13:51:28 +0100
-Subject: [PATCH] ptxas: disable version key for non-cuda targets
-
----
- python/triton/runtime/jit.py | 4 ++--
- 1 file changed, 2 insertions(+), 2 deletions(-)
-
-diff --git a/python/triton/runtime/jit.py b/python/triton/runtime/jit.py
-index d55972b4b..bd875a701 100644
---- a/python/triton/runtime/jit.py
-+++ b/python/triton/runtime/jit.py
-@@ -117,8 +117,8 @@ def version_key():
-         with open(lib.module_finder.find_spec(lib.name).origin, "rb") as f:
-             contents += [hashlib.md5(f.read()).hexdigest()]
-     # ptxas version
--    ptxas = path_to_ptxas()[0]
--    ptxas_version = hashlib.md5(subprocess.check_output([ptxas, "--version"])).hexdigest()
-+    # ptxas = path_to_ptxas()[0]
-+    ptxas_version = "noptxas"
-     return '-'.join(TRITON_VERSION) + '-' + ptxas_version + '-' + '-'.join(contents)
- 
- 
--- 
-2.43.0
-
diff --git a/pkgs/development/python-modules/openai-triton/default.nix b/pkgs/development/python-modules/openai-triton/default.nix
index 018852bdc743..83e0ea1b54f0 100644
--- a/pkgs/development/python-modules/openai-triton/default.nix
+++ b/pkgs/development/python-modules/openai-triton/default.nix
@@ -19,6 +19,7 @@
 , filelock
 , torchWithRocm
 , python
+, writeScriptBin
 
 , runCommand
 
@@ -27,33 +28,23 @@
 }:
 
 let
-  ptxas = "${cudaPackages.cuda_nvcc}/bin/ptxas"; # Make sure cudaPackages is the right version each update (See python/setup.py)
+  mkBinaryStub = name: "${writeScriptBin name ''
+    echo binary ${name} is not available: openai-triton was built without CUDA support
+  ''}/bin/${name}";
 in
 buildPythonPackage rec {
   pname = "triton";
-  version = "2.1.0";
+  version = "2.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "openai";
     repo = pname;
-    rev = "v${version}";
-    hash = "sha256-8UTUwLH+SriiJnpejdrzz9qIquP2zBp1/uwLdHmv0XQ=";
+    # Release v2.2.0 is not tagged, but published on pypi: https://github.com/openai/triton/issues/3160
+    rev = "0e7b97bd47fc4beb21ae960a516cd9a7ae9bc060";
+    hash = "sha256-UdxoHkFnFFBfvGa/NvgvGebbtwGYbrAICQR9JZ4nvYo=";
   };
 
-  patches = [
-    # fix overflow error
-    (fetchpatch {
-      url = "https://github.com/openai/triton/commit/52c146f66b79b6079bcd28c55312fc6ea1852519.patch";
-      hash = "sha256-098/TCQrzvrBAbQiaVGCMaF3o5Yc3yWDxzwSkzIuAtY=";
-    })
-  ] ++ lib.optionals (!cudaSupport) [
-    ./0000-dont-download-ptxas.patch
-    # openai-triton wants to get ptxas version even if ptxas is not
-    # used, resulting in ptxas not found error.
-    ./0001-ptxas-disable-version-key-for-non-cuda-targets.patch
-  ];
-
   nativeBuildInputs = [
     setuptools
     pythonRelaxDepsHook
@@ -111,6 +102,11 @@ buildPythonPackage rec {
     # Use our linker flags
     substituteInPlace python/triton/common/build.py \
       --replace '${oldStr}' '${newStr}'
+    # triton/common/build.py will be called both on build, and sometimes in runtime.
+    substituteInPlace python/triton/common/build.py \
+      --replace 'os.getenv("TRITON_LIBCUDA_PATH")' '"${cudaPackages.cuda_cudart}/lib"'
+    substituteInPlace python/triton/common/build.py \
+      --replace 'os.environ.get("CC")' '"${cudaPackages.backendStdenv.cc}/bin/cc"'
   '';
 
   # Avoid GLIBCXX mismatch with other cuda-enabled python packages
@@ -125,24 +121,28 @@ buildPythonPackage rec {
 
     # The rest (including buildPhase) is relative to ./python/
     cd python
+
+    mkdir -p $out/${python.sitePackages}/triton/third_party/cuda/bin
+    function install_binary {
+      export TRITON_''${1^^}_PATH=$2
+      ln -s $2 $out/${python.sitePackages}/triton/third_party/cuda/bin/
+    }
   '' + lib.optionalString cudaSupport ''
     export CC=${cudaPackages.backendStdenv.cc}/bin/cc;
     export CXX=${cudaPackages.backendStdenv.cc}/bin/c++;
 
-    # Work around download_and_copy_ptxas()
-    mkdir -p $PWD/triton/third_party/cuda/bin
-    ln -s ${ptxas} $PWD/triton/third_party/cuda/bin
+    install_binary ptxas ${cudaPackages.cuda_nvcc}/bin/ptxas
+    install_binary cuobjdump ${cudaPackages.cuda_cuobjdump}/bin/cuobjdump
+    install_binary nvdisasm ${cudaPackages.cuda_nvdisasm}/bin/nvdisasm
+  '' + lib.optionalString (!cudaSupport) ''
+    install_binary ptxas ${mkBinaryStub "ptxas"}
+    install_binary cuobjdump ${mkBinaryStub "cuobjdump"}
+    install_binary nvdisasm ${mkBinaryStub "nvdisasm"}
   '';
 
   # CMake is run by setup.py instead
   dontUseCmakeConfigure = true;
 
-  # Setuptools (?) strips runpath and +x flags. Let's just restore the symlink
-  postFixup = lib.optionalString cudaSupport ''
-    rm -f $out/${python.sitePackages}/triton/third_party/cuda/bin/ptxas
-    ln -s ${ptxas} $out/${python.sitePackages}/triton/third_party/cuda/bin/ptxas
-  '';
-
   checkInputs = [ cmake ]; # ctest
   dontUseSetuptoolsCheck = true;
 
