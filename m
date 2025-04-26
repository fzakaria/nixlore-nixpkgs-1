From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python312Packages.wgpu-py: 0.21.1 -> 0.22.1
Date: Sat, 26 Apr 2025 22:58:10 +0000
Message-ID: <402163.patch.a63477fc0ee9@nixpkgs.nixlore.dev>
In-Reply-To: <402163@nixpkgs.nixlore.dev>
References: <402163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402163/commits/a63477fc0ee93993d00b85869af97209f9d687b6
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Requires `pypng` as test dependency now
Also update comment related to testing
---
 .../python-modules/wgpu-py/default.nix        | 19 ++++++++++++++-----
 1 file changed, 14 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/wgpu-py/default.nix b/pkgs/development/python-modules/wgpu-py/default.nix
index eab8ceb8a1dc..3b6ad952e907 100644
--- a/pkgs/development/python-modules/wgpu-py/default.nix
+++ b/pkgs/development/python-modules/wgpu-py/default.nix
@@ -27,6 +27,7 @@
   imageio,
   numpy,
   psutil,
+  pypng,
   pytest,
   ruff,
   trio,
@@ -37,14 +38,14 @@
 }:
 buildPythonPackage rec {
   pname = "wgpu-py";
-  version = "0.21.1";
+  version = "0.22.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pygfx";
     repo = "wgpu-py";
     tag = "v${version}";
-    hash = "sha256-XlV0ovIF3w/u6f65+3c4zAfisCoQDbzMiINJJTR/I6o=";
+    hash = "sha256-sjpTTOYv5FXMieUJvCQ2nJ1I0zaguyd7//vdLlt8Bmk=";
   };
 
   # `requests` is only used to fetch a copy of `wgpu-native` via `tools/hatch_build.py`.
@@ -96,13 +97,21 @@ buildPythonPackage rec {
     imageio
     numpy
     psutil
+    pypng
     pytest
     ruff
     trio
   ];
 
-  # Tests break due to sandboxing on everything except darwin
-  # Prefer to run them in passthru
+  # Tests break due in Linux CI due to wgpu being unable to find any adapters.
+  # Ordinarily, this would be fixed in an approach similar to `pkgs/by-name/wg/wgpu-native/examples.nix`'s
+  # usage of `runtimeInputs` and `makeWrapperArgs`.
+  # Unfortunately, as this is a Python module without a `mainProgram`, `makeWrapperArgs` will not apply here,
+  # as there is no "script" to wrap.
+  #
+  # In addition thereto, the structure of the tests in `wgpu-py` is unconventional, spread in separate folders
+  # all in the repository's root, which causes `pytestCheckHook` to fail for Darwin platforms too.
+  # As such, we delegate testing to `passthru`.
   doCheck = false;
 
   passthru = {
@@ -155,7 +164,7 @@ buildPythonPackage rec {
   meta = {
     description = "WebGPU for Python";
     homepage = "https://github.com/pygfx/wgpu-py";
-    changelog = "https://github.com/pygfx/wgpu-py/blob/v${version}/CHANGELOG.md";
+    changelog = "https://github.com/pygfx/wgpu-py/blob/${src.tag}/CHANGELOG.md";
 
     platforms = lib.platforms.all;
     license = lib.licenses.bsd2;
