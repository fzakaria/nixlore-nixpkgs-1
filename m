From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] python3Packages.flask-alembic: init at 3.1.1
Date: Tue, 29 Apr 2025 10:56:27 +0000
Message-ID: <402797.patch.27d2ca56907b@nixpkgs.nixlore.dev>
In-Reply-To: <402797@nixpkgs.nixlore.dev>
References: <402797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402797/commits/27d2ca56907b3ba51b5756ebfcedc760646ae819
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/flask-alembic/default.nix  | 52 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 54 insertions(+)
 create mode 100644 pkgs/development/python-modules/flask-alembic/default.nix

diff --git a/pkgs/development/python-modules/flask-alembic/default.nix b/pkgs/development/python-modules/flask-alembic/default.nix
new file mode 100644
index 000000000000..7f4a80db80c4
--- /dev/null
+++ b/pkgs/development/python-modules/flask-alembic/default.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pythonAtLeast,
+  flit-core,
+  alembic,
+  flask,
+  sqlalchemy,
+  pytestCheckHook,
+  flask-sqlalchemy,
+  flask-sqlalchemy-lite,
+}:
+
+buildPythonPackage rec {
+  pname = "flask-alembic";
+  version = "3.1.1";
+
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "pallets-eco";
+    repo = "flask-alembic";
+    tag = version;
+    hash = "sha256-iHJr9l3w1WwZXDl573IV7+A7RDcawGL20sxxhAQQ628=";
+  };
+
+  build-system = [ flit-core ];
+
+  dependencies = [
+    alembic
+    flask
+    sqlalchemy
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    flask-sqlalchemy
+    flask-sqlalchemy-lite
+  ];
+
+  pythonImportChecks = [ "flask_alembic" ];
+
+  meta = with lib; {
+    # https://github.com/pallets-eco/flask-alembic/issues/47
+    broken = pythonAtLeast "3.13";
+    homepage = "https://github.com/pallets-eco/flask-alembic";
+    changelog = "https://github.com/pallets-eco/flask-alembic/blob/${src.tag}/CHANGES.md";
+    license = licenses.mit;
+    maintainers = with maintainers; [ erictapen ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 68ea496ad81d..6beafc2cf715 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4981,6 +4981,8 @@ self: super: with self; {
 
   flask-admin = callPackage ../development/python-modules/flask-admin { };
 
+  flask-alembic = callPackage ../development/python-modules/flask-alembic { };
+
   flask-allowed-hosts = callPackage ../development/python-modules/flask-allowed-hosts { };
 
   flask-api = callPackage ../development/python-modules/flask-api { };
