From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.flask-unsign: init at 1.2.1
Date: Sat, 05 Jul 2025 15:41:53 +0000
Message-ID: <422733.patch.2a96f8ef5d2a@nixpkgs.nixlore.dev>
In-Reply-To: <422733@nixpkgs.nixlore.dev>
References: <422733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422733/commits/2a96f8ef5d2ae669243608fee836923900c4cb9f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Command line tool to fetch, decode, brute-force and craft session
cookies of a Flask application

https://github.com/Paradoxis/Flask-Unsign
---
 pkgs/by-name/fl/flask-unsign/package.nix      |  1 +
 .../python-modules/flask-unsign/default.nix   | 50 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 53 insertions(+)
 create mode 100644 pkgs/by-name/fl/flask-unsign/package.nix
 create mode 100644 pkgs/development/python-modules/flask-unsign/default.nix

diff --git a/pkgs/by-name/fl/flask-unsign/package.nix b/pkgs/by-name/fl/flask-unsign/package.nix
new file mode 100644
index 000000000000..4581ddb5244d
--- /dev/null
+++ b/pkgs/by-name/fl/flask-unsign/package.nix
@@ -0,0 +1 @@
+{ python3Packages }: with python3Packages; toPythonApplication flask-unsign
diff --git a/pkgs/development/python-modules/flask-unsign/default.nix b/pkgs/development/python-modules/flask-unsign/default.nix
new file mode 100644
index 000000000000..970e7ddb9c9d
--- /dev/null
+++ b/pkgs/development/python-modules/flask-unsign/default.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  flask,
+  itsdangerous,
+  markupsafe,
+  pytestCheckHook,
+  requests,
+  setuptools,
+  werkzeug,
+}:
+
+buildPythonPackage rec {
+  pname = "flask-unsign";
+  version = "1.2.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Paradoxis";
+    repo = "Flask-Unsign";
+    tag = "v${version}";
+    hash = "sha256-/WK3g6Ef3mSKeT3aaSAh5J8estUN4sNmM9Tq9An/18A=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    flask
+    itsdangerous
+    markupsafe
+    requests
+    werkzeug
+  ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "flask_unsign" ];
+
+  pytestFlagsArray = [ "tests/flask_unsign.py" ];
+
+  meta = {
+    description = "Command line tool to fetch, decode, brute-force and craft session cookies of Flask applications";
+    homepage = "https://github.com/Paradoxis/Flask-Unsign";
+    changelog = "https://github.com/Paradoxis/Flask-Unsign/releases/tag/${src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "flask-unsign";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5e6721686eb1..753bb2063e84 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5236,6 +5236,8 @@ self: super: with self; {
 
   flask-themes2 = callPackage ../development/python-modules/flask-themes2 { };
 
+  flask-unsign = callPackage ../development/python-modules/flask-unsign { };
+
   flask-versioned = callPackage ../development/python-modules/flask-versioned { };
 
   flask-webtest = callPackage ../development/python-modules/flask-webtest { };
