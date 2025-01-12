From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] python312Packages.flask-silk: refactor
Date: Sun, 12 Jan 2025 05:11:47 +0000
Message-ID: <373118.patch.624446569ad1@nixpkgs.nixlore.dev>
In-Reply-To: <373118@nixpkgs.nixlore.dev>
References: <373118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373118/commits/624446569ad1088f5f34ce4262e7adde7a943674
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/flask-silk/default.nix     | 26 +++++++++++++++----
 1 file changed, 21 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/flask-silk/default.nix b/pkgs/development/python-modules/flask-silk/default.nix
index d3eb2bf74202..8cb47f81e530 100644
--- a/pkgs/development/python-modules/flask-silk/default.nix
+++ b/pkgs/development/python-modules/flask-silk/default.nix
@@ -2,12 +2,15 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  setuptools,
   flask,
+  pytestCheckHook,
 }:
 
 buildPythonPackage {
   pname = "flask-silk";
   version = "0.2-unstable-2018-06-14";
+  pyproject = true;
 
   # master fixes flask import syntax and has no major changes
   # new release requested: https://github.com/sublee/flask-silk/pull/6
@@ -15,15 +18,28 @@ buildPythonPackage {
     owner = "sublee";
     repo = "flask-silk";
     rev = "3a8166550f9a0ec52edae7bf31d9818c4c15c531";
-    sha256 = "0mplziqw52jfspas6vsm210lmxqqzgj0dxm8y0i3gpbyyykwcmh0";
+    hash = "sha256-AFbGp/d+3Tci8Kj2BuT7GPdKQRBVb6PV1U6KwnH89FY=";
   };
 
-  propagatedBuildInputs = [ flask ];
+  build-system = [ setuptools ];
 
-  meta = with lib; {
+  dependencies = [ flask ];
+
+  pythonImportsCheck = [ "flask_silk" ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pytestFlagsArray = [ "test.py" ];
+
+  disabledTests = [
+    # requires network access
+    "test_subdomain"
+  ];
+
+  meta = {
     description = "Adds silk icons to your Flask application or module, or extension";
-    license = licenses.bsd3;
-    maintainers = teams.sage.members;
+    license = lib.licenses.bsd3;
+    maintainers = lib.teams.sage.members;
     homepage = "https://github.com/sublee/flask-silk";
   };
 }
