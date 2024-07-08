From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/12] python311Packages.apeye: init at 1.4.1
Date: Mon, 08 Jul 2024 11:31:09 +0000
Message-ID: <325516.patch.604da6dea62e@nixpkgs.nixlore.dev>
In-Reply-To: <325516@nixpkgs.nixlore.dev>
References: <325516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325516/commits/604da6dea62e3f3d03effe125223df4a19889987
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/apeye/default.nix          | 63 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 65 insertions(+)
 create mode 100644 pkgs/development/python-modules/apeye/default.nix

diff --git a/pkgs/development/python-modules/apeye/default.nix b/pkgs/development/python-modules/apeye/default.nix
new file mode 100644
index 000000000000..2581a536812d
--- /dev/null
+++ b/pkgs/development/python-modules/apeye/default.nix
@@ -0,0 +1,63 @@
+{ lib
+, buildPythonPackage
+, pythonOlder
+, fetchFromGitHub
+, flit-core
+, apeye-core
+, domdf-python-tools
+, platformdirs
+, requests
+, cachecontrol
+, lockfile
+, pytestCheckHook
+}:
+
+buildPythonPackage rec {
+  pname = "apeye";
+  version = "1.4.1";
+  pyproject = true;
+
+  disabled = pythonOlder "3.6";
+
+  src = fetchFromGitHub {
+    owner = "domdfcoding";
+    repo = "apeye";
+    rev = "v${version}";
+    hash = "sha256-kxFVsGMqOrrelqiiRh7U/VdG/1WTY6MxCKI/keUjBTM=";
+  };
+
+  nativeBuildInputs = [
+    flit-core
+  ];
+
+  propagatedBuildInputs = [
+    apeye-core
+    domdf-python-tools
+    platformdirs
+    requests
+  ];
+
+  passthru.optional-dependencies = {
+    all = lib.flatten (lib.attrValues (lib.filterAttrs (n: v: n != "all") passthru.optional-dependencies));
+    limiter = [
+      cachecontrol
+      lockfile
+    ];
+  };
+
+  pythonImportsCheck = [ "apeye" ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  # requires coincidence which hasn't been packaged yet
+  doCheck = false;
+
+  meta = {
+    description = "Handy tools for working with URLs and APIs";
+    homepage = "https://github.com/domdfcoding/apeye";
+    license = lib.licenses.lgpl3Plus;
+    maintainers = with lib.maintainers; [ dotlambda ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9b7d7761a66c..fb5be0bc1adf 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -643,6 +643,8 @@ self: super: with self; {
 
   apcaccess = callPackage ../development/python-modules/apcaccess { };
 
+  apeye = callPackage ../development/python-modules/apeye { };
+
   apeye-core = callPackage ../development/python-modules/apeye-core { };
 
   apipkg = callPackage ../development/python-modules/apipkg { };
