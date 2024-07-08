From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/12] python311Packages.apeye-core: init at 1.1.3
Date: Mon, 08 Jul 2024 11:31:08 +0000
Message-ID: <325516.patch.7f08d42e9b5a@nixpkgs.nixlore.dev>
In-Reply-To: <325516@nixpkgs.nixlore.dev>
References: <325516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325516/commits/7f08d42e9b5a9f4767457427bedd6c198e220bda
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/apeye-core/default.nix     | 49 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/development/python-modules/apeye-core/default.nix

diff --git a/pkgs/development/python-modules/apeye-core/default.nix b/pkgs/development/python-modules/apeye-core/default.nix
new file mode 100644
index 000000000000..84b7ecc710ba
--- /dev/null
+++ b/pkgs/development/python-modules/apeye-core/default.nix
@@ -0,0 +1,49 @@
+{ lib
+, buildPythonPackage
+, pythonOlder
+, fetchFromGitHub
+, hatch-requirements-txt
+, domdf-python-tools
+, idna
+, pytestCheckHook
+}:
+
+buildPythonPackage rec {
+  pname = "apeye-core";
+  version = "1.1.3";
+  pyproject = true;
+
+  disabled = pythonOlder "3.6";
+
+  src = fetchFromGitHub {
+    owner = "domdfcoding";
+    repo = "apeye-core";
+    rev = "v${version}";
+    hash = "sha256-qWuJAch0x7Mmf3f8tXdHnxVUXSHVA9PCZsSAkIpKIRQ=";
+  };
+
+  build-system = [
+    hatch-requirements-txt
+  ];
+
+  dependencies = [
+    domdf-python-tools
+    idna
+  ];
+
+  pythonImportsCheck = [ "apeye_core" ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  # requires coincidence which hasn't been packaged yet
+  doCheck = false;
+
+  meta = {
+    description = "Core (offline) functionality for the apeye library";
+    homepage = "https://github.com/domdfcoding/apeye-core";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ dotlambda ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 34b8b18ae152..9b7d7761a66c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -643,6 +643,8 @@ self: super: with self; {
 
   apcaccess = callPackage ../development/python-modules/apcaccess { };
 
+  apeye-core = callPackage ../development/python-modules/apeye-core { };
+
   apipkg = callPackage ../development/python-modules/apipkg { };
 
   apischema = callPackage ../development/python-modules/apischema { };
