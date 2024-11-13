From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/16] python312Packages.osrf-pycommon: init at 2.1.4
Date: Wed, 13 Nov 2024 09:09:02 +0000
Message-ID: <355629.patch.124e71946436@nixpkgs.nixlore.dev>
In-Reply-To: <355629@nixpkgs.nixlore.dev>
References: <355629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355629/commits/124e719464369b9cf73ef1ebe9d1d5de4b52e9e1
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/osrf-pycommon/default.nix  | 43 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/development/python-modules/osrf-pycommon/default.nix

diff --git a/pkgs/development/python-modules/osrf-pycommon/default.nix b/pkgs/development/python-modules/osrf-pycommon/default.nix
new file mode 100644
index 000000000000..779a9d828f58
--- /dev/null
+++ b/pkgs/development/python-modules/osrf-pycommon/default.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  flake8,
+  pytestCheckHook,
+  nix-update-script,
+}:
+
+buildPythonPackage rec {
+  pname = "osrf-pycommon";
+  version = "2.1.4";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "osrf";
+    repo = "osrf_pycommon";
+    tag = version;
+    hash = "sha256-NOedHm5ERwZHA16qfvoG5bfh+g1n6CXms9JbLvqRejg=";
+  };
+
+  build-system = [ setuptools ];
+
+  checkInputs = [
+    pytestCheckHook
+    flake8
+  ];
+
+  pythonImportsCheck = [ "osrf_pycommon" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Commonly needed Python modules, used by Python software developed at OSRF";
+    homepage = "https://github.com/osrf/osrf_pycommon";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      pandapip1
+      lopsided98
+    ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 079fd6114222..495b15272e94 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9923,6 +9923,8 @@ self: super: with self; {
 
   osqp = callPackage ../development/python-modules/osqp { };
 
+  osrf-pycommon = callPackage ../development/python-modules/osrf-pycommon { };
+
   oss2 = callPackage ../development/python-modules/oss2 { };
 
   ossfs = callPackage ../development/python-modules/ossfs { };
