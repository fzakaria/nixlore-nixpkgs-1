From: "Vladimir Timofeenko" <id@vtimofeenko.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.snowflake-core: init at 1.4.0
Date: Fri, 23 May 2025 20:36:03 +0000
Message-ID: <410305.patch.9435c037d339@nixpkgs.nixlore.dev>
In-Reply-To: <410305@nixpkgs.nixlore.dev>
References: <410305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410305/commits/9435c037d3393eedbf405e3da69ce80d34a9846d
X-GitHub-Login: VTimofeenko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/snowflake-core/default.nix | 56 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 58 insertions(+)
 create mode 100644 pkgs/development/python-modules/snowflake-core/default.nix

diff --git a/pkgs/development/python-modules/snowflake-core/default.nix b/pkgs/development/python-modules/snowflake-core/default.nix
new file mode 100644
index 000000000000..3c3349a2e082
--- /dev/null
+++ b/pkgs/development/python-modules/snowflake-core/default.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  buildPythonPackage,
+  pydantic,
+  python-dateutil,
+  requests,
+  snowflake-connector-python,
+  pyyaml,
+  urllib3,
+  fetchPypi,
+  pythonOlder,
+  hatchling,
+}:
+
+buildPythonPackage rec {
+  pname = "snowflake-core";
+  version = "1.4.0";
+  pyproject = true;
+
+  disabled = pythonOlder "3.9";
+
+  src = fetchPypi {
+    pname = "snowflake_core";
+    inherit version;
+    hash = "sha256-3BzO3s5BtS/cuF+JwKuAG8Usca5oo79ffp33TXUP5E8=";
+  };
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    pydantic
+    python-dateutil
+    pyyaml
+    requests
+    snowflake-connector-python
+    urllib3
+  ];
+
+  pythonRelaxDeps = [
+    "pyopenssl"
+  ];
+
+  # Tests require access to Snowflake
+  doCheck = false;
+
+  pythonImportsCheck = [
+    "snowflake.core"
+  ];
+
+  meta = {
+    description = "Subpackage providing Python access to Snowflake entity metadata.";
+    homepage = "https://pypi.org/project/snowflake.core";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.vtimofeenko ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 95f3fe42791a..a7ffe8d92a1e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16436,6 +16436,8 @@ self: super: with self; {
     callPackage ../development/python-modules/snowflake-connector-python
       { };
 
+  snowflake-core = callPackage ../development/python-modules/snowflake-core { };
+
   snowflake-sqlalchemy = callPackage ../development/python-modules/snowflake-sqlalchemy { };
 
   snowplow-tracker = callPackage ../development/python-modules/snowplow-tracker { };
