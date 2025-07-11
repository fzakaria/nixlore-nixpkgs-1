From: "Benjamin Lemouzy" <blemouzy.ml@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pymodbustcp: init at 0.3.0
Date: Fri, 11 Jul 2025 16:53:55 +0000
Message-ID: <424357.patch.4858fca241bb@nixpkgs.nixlore.dev>
In-Reply-To: <424357@nixpkgs.nixlore.dev>
References: <424357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424357/commits/4858fca241bb704fd3807bd9f476f426f5f22c3b
X-GitHub-Login: blemouzy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pymodbustcp/default.nix    | 33 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/development/python-modules/pymodbustcp/default.nix

diff --git a/pkgs/development/python-modules/pymodbustcp/default.nix b/pkgs/development/python-modules/pymodbustcp/default.nix
new file mode 100644
index 000000000000..3f7f11874787
--- /dev/null
+++ b/pkgs/development/python-modules/pymodbustcp/default.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pythonOlder,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "pyModbusTCP";
+  version = "0.3.0";
+  pyproject = true;
+
+  disabled = pythonOlder "3.8";
+
+  src = fetchFromGitHub {
+    owner = "sourceperl";
+    repo = "pyModbusTCP";
+    tag = "v${version}";
+    hash = "sha256-troGTvGTzOTsbux7QQ6L6sHvjPIU9VRLHqFOBHEHUl0=";
+  };
+
+  build-system = [ setuptools ];
+
+  pythonImportsCheck = [ "pyModbusTCP" ];
+
+  meta = {
+    description = "Simple Modbus/TCP client library for Python";
+    homepage = "https://github.com/sourceperl/pyModbusTCP";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ blemouzy ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0fa1785ca73d..2df9ae107585 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14147,6 +14147,8 @@ self: super: with self; {
 
   pymodbus-repl = callPackage ../development/python-modules/pymodbus-repl { };
 
+  pymodbustcp = callPackage ../development/python-modules/pymodbustcp { };
+
   pymodes = callPackage ../development/python-modules/pymodes { };
 
   pymonctl = callPackage ../development/python-modules/pymonctl { };
