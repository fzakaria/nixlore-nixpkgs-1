From: "stephen-huan" <stephen-huan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.jax: add missing cuda libraries
Date: Mon, 20 Jan 2025 01:21:12 +0000
Message-ID: <375186.c2601139210@nixpkgs.nixlore.dev>
In-Reply-To: <375186@nixpkgs.nixlore.dev>
References: <375186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375186#issuecomment-2601139210
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not so important, but while trying to debug I found commands like
```bash
python -c "from jax._src.xla_bridge import _check_cuda_versions; _check_cuda_versions()"
```
are failing with the following error message since they rely directly on [jax-cuda12-plugin](https://github.com/jax-ml/jax/blob/d415c80b86b23d449e985037d89e551d41cffa61/jax/_src/lib/__init__.py#L103-L106) (and not jax-cuda12-pjrt).

traceback
```python
Traceback (most recent call last):
  File "<string>", line 1, in <module>
  File "/nix/store/hp5n2nk09rv4c6gj3pvqba387zclcvjq-python3-3.12.8-env/lib/python3.12/site-packages/jax/_src/xla_bridge.py", line 431, in _check_cuda_versions
    raise RuntimeError(f'Unable to use CUDA because of the '
RuntimeError: Unable to use CUDA because of the following issues with CUDA components:
Unable to load CUDA. Is it installed?
Traceback (most recent call last):
  File "/nix/store/hp5n2nk09rv4c6gj3pvqba387zclcvjq-python3-3.12.8-env/lib/python3.12/site-packages/jax/_src/xla_bridge.py", line 349, in _version_check
    version = get_version()
              ^^^^^^^^^^^^^
RuntimeError: jaxlib/cuda/versions_helpers.cc:33: operation cudaRuntimeGetVersion(&version) failed: Error loading CUDA libraries. GPU will not be used.

--------------------------------------------------
Unable to load cuDNN. Is it installed?
Traceback (most recent call last):
  File "/nix/store/hp5n2nk09rv4c6gj3pvqba387zclcvjq-python3-3.12.8-env/lib/python3.12/site-packages/jax/_src/xla_bridge.py", line 349, in _version_check
    version = get_version()
              ^^^^^^^^^^^^^
RuntimeError: cuDNN not found.

--------------------------------------------------
Unable to load cuFFT. Is it installed?
Traceback (most recent call last):
  File "/nix/store/hp5n2nk09rv4c6gj3pvqba387zclcvjq-python3-3.12.8-env/lib/python3.12/site-packages/jax/_src/xla_bridge.py", line 349, in _version_check
    version = get_version()
              ^^^^^^^^^^^^^
RuntimeError: jaxlib/cuda/versions_helpers.cc:54: operation cufftGetVersion(&version) failed: cuFFT internal error

--------------------------------------------------
Unable to load cuSOLVER. Is it installed?
Traceback (most recent call last):
  File "/nix/store/hp5n2nk09rv4c6gj3pvqba387zclcvjq-python3-3.12.8-env/lib/python3.12/site-packages/jax/_src/xla_bridge.py", line 349, in _version_check
    version = get_version()
              ^^^^^^^^^^^^^
RuntimeError: jaxlib/cuda/versions_helpers.cc:61: operation cusolverGetVersion(&version) failed: cuSolver internal error

--------------------------------------------------
Unable to load cuPTI. Is it installed?
Traceback (most recent call last):
  File "/nix/store/hp5n2nk09rv4c6gj3pvqba387zclcvjq-python3-3.12.8-env/lib/python3.12/site-packages/jax/_src/xla_bridge.py", line 349, in _version_check
    version = get_version()
              ^^^^^^^^^^^^^
RuntimeError: jaxlib/cuda/versions_helpers.cc:47: operation cuptiGetVersion(&version) failed: Unknown CUPTI error 999. This probably means that JAX was unable to load cupti.

--------------------------------------------------
Unable to load cuBLAS. Is it installed?
Traceback (most recent call last):
  File "/nix/store/hp5n2nk09rv4c6gj3pvqba387zclcvjq-python3-3.12.8-env/lib/python3.12/site-packages/jax/_src/xla_bridge.py", line 349, in _version_check
    version = get_version()
              ^^^^^^^^^^^^^
RuntimeError: jaxlib/cuda/versions_helpers.cc:71: operation cublasGetVersion( nullptr, &version) failed: cuBlas internal error

--------------------------------------------------
Unable to load cuSPARSE. Is it installed?
Traceback (most recent call last):
  File "/nix/store/hp5n2nk09rv4c6gj3pvqba387zclcvjq-python3-3.12.8-env/lib/python3.12/site-packages/jax/_src/xla_bridge.py", line 349, in _version_check
    version = get_version()
              ^^^^^^^^^^^^^
RuntimeError: jaxlib/cuda/versions_helpers.cc:80: operation cusparseGetProperty(MAJOR_VERSION, &major) failed: The cuSPARSE library was not found.
```
I tried using the same `patchelf` strategy as in jax-cuda12-pjrt, but it's not working... not sure what's going wrong.

https://github.com/NixOS/nixpkgs/blob/5df43628fdf08d642be8ba5b3625a6c70731c19c/pkgs/development/python-modules/jax-cuda12-pjrt/default.nix#L77-L79
```diff
--- a/pkgs/development/python-modules/jax-cuda12-plugin/default.nix
+++ b/pkgs/development/python-modules/jax-cuda12-plugin/default.nix
@@ -3,6 +3,7 @@
   stdenv,
   buildPythonPackage,
   fetchPypi,
+  addDriverRunpath,
   autoPatchelfHook,
   pypaInstallHook,
   wheelUnpackHook,
@@ -15,6 +16,22 @@ let
   inherit (cudaPackages) cudaVersion;
   inherit (jaxlib) version;
 
+  cudaLibPath = lib.makeLibraryPath (
+    with cudaPackages;
+    [
+      (lib.getLib libcublas) # libcublas.so
+      (lib.getLib cuda_cupti) # libcupti.so
+      (lib.getLib cuda_cudart) # libcudart.so
+      (lib.getLib cudnn) # libcudnn.so
+      (lib.getLib libcufft) # libcufft.so
+      (lib.getLib libcusolver) # libcusolver.so
+      (lib.getLib libcusparse) # libcusparse.so
+      (lib.getLib nccl) # libnccl.so
+      (lib.getLib libnvjitlink) # libnvJitLink.so
+      (lib.getLib addDriverRunpath.driverLink) # libcuda.so
+    ]
+  );
+
   getSrcFromPypi =
     {
       platform,
@@ -94,12 +111,20 @@ buildPythonPackage {
     wheelUnpackHook
   ];
 
+  postInstall = ''
+    cp -r ${jax-cuda12-pjrt}/${python.sitePackages}/jax_plugins/nvidia/cuda_nvcc -T $out/${python.sitePackages}/jax_cuda12_plugin/cuda
+  '';
+
+  preInstallCheck = ''
+    patchelf --add-rpath "${cudaLibPath}" $out/${python.sitePackages}/jax_cuda12_plugin/*.so
+  '';
+
   dependencies = [ jax-cuda12-pjrt ];
 
   pythonImportsCheck = [ "jax_cuda12_plugin" ];
 
-  # no tests
-  doCheck = false;
+  # FIXME: there are no tests, but we need to run preInstallCheck above
+  doCheck = true;
 
   meta = {
     description = "JAX Plugin for CUDA12";
```
