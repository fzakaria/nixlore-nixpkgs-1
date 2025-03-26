From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/22] python313Packages.atopile: 0.10.15 -> 0.10.23
Date: Wed, 26 Mar 2025 01:31:36 +0000
Message-ID: <393261.patch.7b399afac28e@nixpkgs.nixlore.dev>
In-Reply-To: <393261@nixpkgs.nixlore.dev>
References: <393261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393261/commits/7b399afac28eb3d8d2609223d9fa36f9112d14e3
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/atopile/atopile/compare/v0.10.15...v0.10.23

python313Packages.atopile: remove posthog patch
---
 pkgs/development/python-modules/atopile/default.nix | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/atopile/default.nix b/pkgs/development/python-modules/atopile/default.nix
index 80df90597e75..080d1bb8aa90 100644
--- a/pkgs/development/python-modules/atopile/default.nix
+++ b/pkgs/development/python-modules/atopile/default.nix
@@ -21,6 +21,7 @@
   fastapi-github-oidc,
   freetype-py,
   gitpython,
+  kicad-python,
   kicadcliwrapper,
   matplotlib,
   mcp,
@@ -56,7 +57,7 @@
 
 buildPythonPackage rec {
   pname = "atopile";
-  version = "0.10.15";
+  version = "0.10.23";
   pyproject = true;
 
   disabled = pythonOlder "3.13";
@@ -65,7 +66,7 @@ buildPythonPackage rec {
     owner = "atopile";
     repo = "atopile";
     tag = "v${version}";
-    hash = "sha256-18+hPvVSKgYnjpreJLs4ZeeA1T8gCDtoXWznOFjMEwA=";
+    hash = "sha256-dwlST3Cf4SLSYvuaPBbpkwHG0c57NZ+9tIWXcXsI1wQ=";
   };
 
   build-system = [
@@ -93,6 +94,7 @@ buildPythonPackage rec {
     fastapi-github-oidc
     freetype-py
     gitpython
+    kicad-python
     kicadcliwrapper
     matplotlib
     mcp
@@ -124,11 +126,6 @@ buildPythonPackage rec {
     "zstd"
   ];
 
-  postPatch = ''
-    substituteInPlace src/atopile/telemetry.py \
-      --replace-fail "api_key=" "project_api_key="
-  '';
-
   pythonImportsCheck = [ "atopile" ];
 
   preCheck = ''
