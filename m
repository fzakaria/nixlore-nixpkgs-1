From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/28] python311Packages.flask-gravatar: modernize
Date: Mon, 12 Aug 2024 02:02:02 +0000
Message-ID: <334030.patch.fc93476f3153@nixpkgs.nixlore.dev>
In-Reply-To: <334030@nixpkgs.nixlore.dev>
References: <334030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334030/commits/fc93476f31531f2f81e15e8b9aa79e62b68b0de5
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/flask-gravatar/default.nix       | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/flask-gravatar/default.nix b/pkgs/development/python-modules/flask-gravatar/default.nix
index 9194a9436ac6..81a29a3c56fa 100644
--- a/pkgs/development/python-modules/flask-gravatar/default.nix
+++ b/pkgs/development/python-modules/flask-gravatar/default.nix
@@ -12,13 +12,14 @@
 
   # tests
   pytestCheckHook,
+  pytest-cov-stub,
   pygments,
 }:
 
 buildPythonPackage rec {
   pname = "flask-gravatar";
   version = "0.5.0";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     pname = "Flask-Gravatar";
@@ -39,18 +40,18 @@ buildPythonPackage rec {
      -e "s|tests_require=tests_require,||g" \
      -e "s|extras_require=extras_require,||g" \
      -e "s|setup_requires=setup_requires,||g"
-    # pep8 is deprecated and cov not needed
+    # pep8 is deprecated
     substituteInPlace pytest.ini \
-     --replace "--pep8" "" \
-     --replace "--cov=flask_gravatar --cov-report=term-missing" ""
+     --replace-fail "--pep8" ""
   '';
 
-  nativeBuildInputs = [ setuptools ];
+  build-system = [ setuptools ];
 
-  propagatedBuildInputs = [ flask ];
+  dependencies = [ flask ];
 
   nativeCheckInputs = [
     pytestCheckHook
+    pytest-cov-stub
     pygments
   ];
 
