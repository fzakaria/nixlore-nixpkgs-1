From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/49] python312Packages.uiprotect: 6.0.1 -> 6.0.2
Date: Sun, 01 Sep 2024 02:37:20 +0000
Message-ID: <338722.patch.6225ca270cc9@nixpkgs.nixlore.dev>
In-Reply-To: <338722@nixpkgs.nixlore.dev>
References: <338722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338722/commits/6225ca270cc968964d16a665dfdf1ea91fe47fb2
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/uilibs/uiprotect/compare/refs/tags/v6.0.1...v6.0.2

Changelog: https://github.com/uilibs/uiprotect/blob/refs/tags/v6.0.2/CHANGELOG.md
---
 .../python-modules/uiprotect/default.nix        | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/uiprotect/default.nix b/pkgs/development/python-modules/uiprotect/default.nix
index 6580e40e92e3..bee77028970e 100644
--- a/pkgs/development/python-modules/uiprotect/default.nix
+++ b/pkgs/development/python-modules/uiprotect/default.nix
@@ -30,6 +30,7 @@
   ffmpeg,
   pytest-asyncio,
   pytest-benchmark,
+  pytest-cov-stub,
   pytest-timeout,
   pytest-xdist,
   pytestCheckHook,
@@ -37,7 +38,7 @@
 
 buildPythonPackage rec {
   pname = "uiprotect";
-  version = "6.0.1";
+  version = "6.0.2";
   pyproject = true;
 
   disabled = pythonOlder "3.10";
@@ -46,16 +47,15 @@ buildPythonPackage rec {
     owner = "uilibs";
     repo = "uiprotect";
     rev = "refs/tags/v${version}";
-    hash = "sha256-2rkXaFzdIOCGF60k7TpqAqTSxFFhmqhY8yKm7cEvgkE=";
+    hash = "sha256-3Dmim+wSAhco3KvtbAT/f/feNriaI22m0ml4L9SJFPs=";
   };
 
-  postPatch = ''
-    sed -i "/addopts =/d" pyproject.toml
-  '';
-
   build-system = [ poetry-core ];
 
-  pythonRelaxDeps = [ "pydantic" ];
+  pythonRelaxDeps = [
+    "aiofiles"
+    "pydantic"
+  ];
 
   dependencies = [
     aiofiles
@@ -81,6 +81,7 @@ buildPythonPackage rec {
     ffmpeg # Required for command ffprobe
     pytest-asyncio
     pytest-benchmark
+    pytest-cov-stub
     pytest-timeout
     pytest-xdist
     pytestCheckHook
@@ -91,7 +92,7 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "uiprotect" ];
 
   meta = with lib; {
-    description = "Python API for UniFi Protect (Unofficial";
+    description = "Python API for UniFi Protect (Unofficial)";
     homepage = "https://github.com/uilibs/uiprotect";
     changelog = "https://github.com/uilibs/uiprotect/blob/${src.rev}/CHANGELOG.md";
     license = licenses.mit;
