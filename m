From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] python312Packages.accelerate: 1.3.0 -> 1.5.2
Date: Tue, 25 Mar 2025 09:34:45 +0000
Message-ID: <393024.patch.841dff240caa@nixpkgs.nixlore.dev>
In-Reply-To: <393024@nixpkgs.nixlore.dev>
References: <393024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393024/commits/841dff240caa99083ade2dc194975d01b5055e74
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/huggingface/accelerate/compare/refs/tags/v1.3.0...v1.5.2

Changelog: https://github.com/huggingface/accelerate/releases/tag/v1.5.2
---
 pkgs/development/python-modules/accelerate/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/accelerate/default.nix b/pkgs/development/python-modules/accelerate/default.nix
index 54584ca83e60..ed2243b96273 100644
--- a/pkgs/development/python-modules/accelerate/default.nix
+++ b/pkgs/development/python-modules/accelerate/default.nix
@@ -33,14 +33,14 @@
 
 buildPythonPackage rec {
   pname = "accelerate";
-  version = "1.3.0";
+  version = "1.5.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "huggingface";
     repo = "accelerate";
     tag = "v${version}";
-    hash = "sha256-HcbvQL8nASsZcfjAoPbQKNoEkSLp5Vmus2MEa3Dv6Po=";
+    hash = "sha256-J4eDm/PcyKK3256l6CAWUj4AWTB6neTKgxbBmul0BPE=";
   };
 
   buildInputs = [ llvmPackages.openmp ];
@@ -67,7 +67,7 @@ buildPythonPackage rec {
   ];
 
   preCheck = lib.optionalString config.cudaSupport ''
-    export TRITON_PTXAS_PATH="${cudatoolkit}/bin/ptxas"
+    export TRITON_PTXAS_PATH="${lib.getExe' cudatoolkit "ptxas"}"
   '';
   pytestFlagsArray = [ "tests" ];
   disabledTests =
