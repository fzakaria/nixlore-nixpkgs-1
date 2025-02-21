From: "Pavol Rusnak" <pavol@rusnak.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.vllm: 0.7.2 -> 0.7.3
Date: Fri, 21 Feb 2025 18:49:30 +0000
Message-ID: <384008.patch.6d191809fd21@nixpkgs.nixlore.dev>
In-Reply-To: <384008@nixpkgs.nixlore.dev>
References: <384008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384008/commits/6d191809fd21d5f460177773b24795c20aebe3d2
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vllm/0003-propagate-pythonpath.patch           | 14 +++++++-------
 pkgs/development/python-modules/vllm/default.nix   | 11 ++++++-----
 2 files changed, 13 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/vllm/0003-propagate-pythonpath.patch b/pkgs/development/python-modules/vllm/0003-propagate-pythonpath.patch
index 9edf6021f5d4..59267a8f0548 100644
--- a/pkgs/development/python-modules/vllm/0003-propagate-pythonpath.patch
+++ b/pkgs/development/python-modules/vllm/0003-propagate-pythonpath.patch
@@ -1,12 +1,12 @@
 diff --git a/vllm/model_executor/models/registry.py b/vllm/model_executor/models/registry.py
-index f5a02a5b..e830f987 100644
+index 81623def..2a6e2c92 100644
 --- a/vllm/model_executor/models/registry.py
 +++ b/vllm/model_executor/models/registry.py
-@@ -482,6 +482,7 @@ def _run_in_subprocess(fn: Callable[[], _T]) -> _T:
-         returned = subprocess.run(
-             [sys.executable, "-m", "vllm.model_executor.models.registry"],
-             input=input_bytes,
-+            env={'PYTHONPATH': ':'.join(sys.path)},
-             capture_output=True)
+@@ -521,6 +521,7 @@ def _run_in_subprocess(fn: Callable[[], _T]) -> _T:
+         # contains relative imports
+         returned = subprocess.run(_SUBPROCESS_COMMAND,
+                                   input=input_bytes,
++                                  env={'PYTHONPATH': ':'.join(sys.path)},
+                                   capture_output=True)
  
          # check if the subprocess is successful
diff --git a/pkgs/development/python-modules/vllm/default.nix b/pkgs/development/python-modules/vllm/default.nix
index 0d69993ab765..c35e30e84f9f 100644
--- a/pkgs/development/python-modules/vllm/default.nix
+++ b/pkgs/development/python-modules/vllm/default.nix
@@ -89,15 +89,16 @@ let
 
   vllm-flash-attn = stdenv.mkDerivation rec {
     pname = "vllm-flash-attn";
-    version = "2.6.2";
+    # https://github.com/vllm-project/flash-attention/blob/${src.rev}/vllm_flash_attn/__init__.py
+    version = "2.7.2.post1";
 
     # see CMakeLists.txt, grepping for GIT_TAG near vllm-flash-attn
     # https://github.com/vllm-project/vllm/blob/${version}/CMakeLists.txt
     src = fetchFromGitHub {
       owner = "vllm-project";
       repo = "flash-attention";
-      rev = "d4e09037abf588af1ec47d0e966b237ee376876c";
-      hash = "sha256-KFEsZlrwvCgvPzQ/pCLWcnbGq89mWE3yTDdtJSV9MII=";
+      rev = "720c94869cf2e0ff5a706e9c7f1dce0939686ade";
+      hash = "sha256-UXbBfzBCOBjRRAAOhIzt0E27VjC6xu4G1CkZfu9LKRs=";
     };
 
     dontConfigure = true;
@@ -195,7 +196,7 @@ in
 
 buildPythonPackage rec {
   pname = "vllm";
-  version = "0.7.2";
+  version = "0.7.3";
   pyproject = true;
 
   stdenv = if cudaSupport then cudaPackages.backendStdenv else args.stdenv;
@@ -204,7 +205,7 @@ buildPythonPackage rec {
     owner = "vllm-project";
     repo = pname;
     tag = "v${version}";
-    hash = "sha256-j59DpNuO5TgGD6UVGzueSTumd7mDMB4l1QytV3rFIJE=";
+    hash = "sha256-gudlikAjwZNkniKRPJYm7beoti8eHp5LaRV2/UNEibo=";
   };
 
   patches = [
