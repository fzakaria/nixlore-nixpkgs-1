From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/22] python313Packages.atopile: 0.9.6 -> 0.10.15
Date: Wed, 26 Mar 2025 01:31:33 +0000
Message-ID: <393261.patch.00b548017949@nixpkgs.nixlore.dev>
In-Reply-To: <393261@nixpkgs.nixlore.dev>
References: <393261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393261/commits/00b5480179494a138f3e3f2521954a4c76cd69eb
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/atopile/atopile/compare/v0.9.6...v0.10.15
---
 .../python-modules/atopile/default.nix            | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/atopile/default.nix b/pkgs/development/python-modules/atopile/default.nix
index d1d1c4e12429..80df90597e75 100644
--- a/pkgs/development/python-modules/atopile/default.nix
+++ b/pkgs/development/python-modules/atopile/default.nix
@@ -12,7 +12,6 @@
   nanobind,
   # deps
   antlr4-python3-runtime,
-  attrs,
   atopile-easyeda2kicad,
   black,
   case-converter,
@@ -24,9 +23,11 @@
   gitpython,
   kicadcliwrapper,
   matplotlib,
+  mcp,
   more-itertools,
   natsort,
   numpy,
+  ordered-set,
   pathvalidate,
   pint,
   posthog,
@@ -55,7 +56,7 @@
 
 buildPythonPackage rec {
   pname = "atopile";
-  version = "0.9.6";
+  version = "0.10.15";
   pyproject = true;
 
   disabled = pythonOlder "3.13";
@@ -64,7 +65,7 @@ buildPythonPackage rec {
     owner = "atopile";
     repo = "atopile";
     tag = "v${version}";
-    hash = "sha256-U+Hw+Dl+47RVl9U6dVZIBo0F7Y7b64P/iyNCDhQoJXU=";
+    hash = "sha256-18+hPvVSKgYnjpreJLs4ZeeA1T8gCDtoXWznOFjMEwA=";
   };
 
   build-system = [
@@ -83,7 +84,6 @@ buildPythonPackage rec {
 
   dependencies = [
     antlr4-python3-runtime
-    attrs
     atopile-easyeda2kicad
     black # used as a dependency
     case-converter
@@ -95,9 +95,11 @@ buildPythonPackage rec {
     gitpython
     kicadcliwrapper
     matplotlib
+    mcp
     more-itertools
     natsort
     numpy
+    ordered-set
     pathvalidate
     pint
     posthog
@@ -117,7 +119,10 @@ buildPythonPackage rec {
     zstd
   ];
 
-  pythonRelaxDeps = [ "zstd" ];
+  pythonRelaxDeps = [
+    "posthog"
+    "zstd"
+  ];
 
   postPatch = ''
     substituteInPlace src/atopile/telemetry.py \
