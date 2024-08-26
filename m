From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python312Packages.flask-sqlalchemy-lite: init at 0.1.0
Date: Mon, 26 Aug 2024 22:57:36 +0000
Message-ID: <337583.patch.b2f84b2b9dbb@nixpkgs.nixlore.dev>
In-Reply-To: <337583@nixpkgs.nixlore.dev>
References: <337583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337583/commits/b2f84b2b9dbb4aee2b8bdc19eecb23e1008d4444
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../flask-sqlalchemy-lite/default.nix         | 45 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/python-modules/flask-sqlalchemy-lite/default.nix

diff --git a/pkgs/development/python-modules/flask-sqlalchemy-lite/default.nix b/pkgs/development/python-modules/flask-sqlalchemy-lite/default.nix
new file mode 100644
index 000000000000..a6afc09f4edf
--- /dev/null
+++ b/pkgs/development/python-modules/flask-sqlalchemy-lite/default.nix
@@ -0,0 +1,45 @@
+{
+  aiosqlite,
+  buildPythonPackage,
+  fetchFromGitHub,
+  flask,
+  flit-core,
+  lib,
+  pytestCheckHook,
+  sqlalchemy,
+}:
+
+buildPythonPackage rec {
+  pname = "flask-sqlalchemy-lite";
+  version = "0.1.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "pallets-eco";
+    repo = "flask-sqlalchemy-lite";
+    rev = "refs/tags/${version}";
+    hash = "sha256-LpdPp5Gp74DSJqD1DJqwNeaMKdN5pEAUkxnKGYZcVis=";
+  };
+
+  build-system = [ flit-core ];
+
+  dependencies = [
+    flask
+    sqlalchemy
+  ] ++ flask.optional-dependencies.async ++ sqlalchemy.optional-dependencies.asyncio;
+
+  pythonImportsCheck = [ "flask_sqlalchemy_lite" ];
+
+  nativeCheckInputs = [
+    aiosqlite
+    pytestCheckHook
+  ];
+
+  meta = {
+    changelog = "https://github.com/pallets-eco/flask-sqlalchemy-lite/blob/${src.rev}/CHANGES.md";
+    description = "Integrate SQLAlchemy with Flask";
+    homepage = "https://github.com/pallets-eco/flask-sqlalchemy-lite";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ dotlambda ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3155021c1c0f..28531c091cce 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4524,6 +4524,8 @@ self: super: with self; {
 
   flask-sqlalchemy = callPackage ../development/python-modules/flask-sqlalchemy { };
 
+  flask-sqlalchemy-lite = callPackage ../development/python-modules/flask-sqlalchemy-lite { };
+
   flask-sslify = callPackage ../development/python-modules/flask-sslify { };
 
   flask-swagger = callPackage ../development/python-modules/flask-swagger { };
