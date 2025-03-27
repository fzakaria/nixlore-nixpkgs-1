From: "Leif Huhn" <lb.github@lisbethmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Set vllm version back to 0.7.3.
Date: Thu, 27 Mar 2025 23:56:48 +0000
Message-ID: <393864.patch.71786b58f395@nixpkgs.nixlore.dev>
In-Reply-To: <393864@nixpkgs.nixlore.dev>
References: <393864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393864/commits/71786b58f395f22a9a2a0673f05ee49dde793fb0
X-GitHub-Login: volfyd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/vllm/default.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/vllm/default.nix b/pkgs/development/python-modules/vllm/default.nix
index 67ef3c3b4730..94c8892a25c6 100644
--- a/pkgs/development/python-modules/vllm/default.nix
+++ b/pkgs/development/python-modules/vllm/default.nix
@@ -246,7 +246,7 @@ in
 
 buildPythonPackage rec {
   pname = "vllm";
-  version = "0.6.6";
+  version = "0.7.3";
   pyproject = true;
 
   stdenv = if cudaSupport then cudaPackages.backendStdenv else args.stdenv;
@@ -255,13 +255,13 @@ buildPythonPackage rec {
     owner = "vllm-project";
     repo = pname;
     tag = "v${version}";
-    hash = "sha256-PVuMu/w2WFpZoNw/3oklV/MPypFbk5phqKU6jSPyDl4="; # 0.6.6
+    hash = "sha256-gudlikAjwZNkniKRPJYm7beoti8eHp5LaRV2/UNEibo=";
   };
 
   patches = [
     ./0002-setup.py-nix-support-respect-cmakeFlags.patch
-    #./0003-propagate-pythonpath.patch
-    #./0004-drop-lsmod.patch
+    ./0003-propagate-pythonpath.patch
+    ./0004-drop-lsmod.patch
   ];
 
   # Ignore the python version check because it hard-codes minor versions and
@@ -306,10 +306,12 @@ buildPythonPackage rec {
         'and torch.version.hip is not None' \
         ' '
 
+      # Instead of getting the version number via looking at the .so, let's
+      # just use the version via the Nix expression.
       substituteInPlace setup.py \
         --replace-fail \
-        'hipcc_version = get_hipcc_rocm_version()' \
-        'hipcc_version = "0.0"'
+        'rocm_version = get_rocm_version()' \
+        'rocm_version = "${rocmPackages.rocm-core.version}"'
 
       # Relax torch dependency manually because the nonstandard requirements format
       # is not caught by pythonRelaxDeps
