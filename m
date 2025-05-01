From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.flask-cors: 5.0.0 -> 5.0.1
Date: Thu, 01 May 2025 20:48:45 +0000
Message-ID: <403441.patch.dbfa6860ff07@nixpkgs.nixlore.dev>
In-Reply-To: <403441@nixpkgs.nixlore.dev>
References: <403441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403441/commits/dbfa6860ff07b57d5f3ab01d5c24166c61531be6
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/corydolphin/flask-cors/compare/refs/tags/5.0.0...refs/tags/5.0.1

Changelog: https://github.com/corydolphin/flask-cors/releases/tag/5.0.1
---
 .../python-modules/flask-cors/default.nix     | 22 +++++++++++--------
 1 file changed, 13 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/flask-cors/default.nix b/pkgs/development/python-modules/flask-cors/default.nix
index 6598575dc727..658cc01ed9c9 100644
--- a/pkgs/development/python-modules/flask-cors/default.nix
+++ b/pkgs/development/python-modules/flask-cors/default.nix
@@ -3,7 +3,7 @@
   fetchFromGitHub,
   buildPythonPackage,
   flask,
-  packaging,
+  werkzeug,
   pytestCheckHook,
   setuptools,
 
@@ -14,34 +14,38 @@
 
 buildPythonPackage rec {
   pname = "flask-cors";
-  version = "5.0.0";
+  version = "5.0.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "corydolphin";
     repo = "flask-cors";
     tag = version;
-    hash = "sha256-DbTeq18CLuwj8lzQnpyPMEfxgR97XlF0s37wkTYd4O4=";
+    hash = "sha256-UVMZGdUpEKx5w85sSe8wSzjNYjsKPdbyBX7/QHJ3cyQ=";
   };
 
-  nativeBuildInputs = [ setuptools ];
+  build-system = [
+    setuptools
+  ];
 
-  propagatedBuildInputs = [ flask ];
+  dependencies = [
+    flask
+    werkzeug
+  ];
 
   nativeCheckInputs = [
     pytestCheckHook
-    packaging
   ];
 
   passthru.tests = {
     inherit aiobotocore moto;
   };
 
-  meta = with lib; {
+  meta = {
     description = "Flask extension adding a decorator for CORS support";
     homepage = "https://github.com/corydolphin/flask-cors";
     changelog = "https://github.com/corydolphin/flask-cors/releases/tag/${src.tag}";
-    license = with licenses; [ mit ];
-    maintainers = with maintainers; [ nickcao ];
+    license = with lib.licenses; [ mit ];
+    maintainers = with lib.maintainers; [ nickcao ];
   };
 }
