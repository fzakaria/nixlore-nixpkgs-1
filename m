From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 070/100] python312Packages.beacontools: init at 2.1.0
Date: Sat, 04 Jan 2025 00:28:02 +0000
Message-ID: <370761.patch.14a209797201@nixpkgs.nixlore.dev>
In-Reply-To: <370761@nixpkgs.nixlore.dev>
References: <370761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370761/commits/14a209797201a28c3bca21dcb12229d6168df9d1
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/beacontools/default.nix    | 53 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 55 insertions(+)
 create mode 100644 pkgs/development/python-modules/beacontools/default.nix

diff --git a/pkgs/development/python-modules/beacontools/default.nix b/pkgs/development/python-modules/beacontools/default.nix
new file mode 100644
index 000000000000..8e6315db900f
--- /dev/null
+++ b/pkgs/development/python-modules/beacontools/default.nix
@@ -0,0 +1,53 @@
+{
+  ahocorapy,
+  buildPythonPackage,
+  construct,
+  fetchFromGitHub,
+  lib,
+  pybluez,
+  pytestCheckHook,
+  setuptools,
+  stdenv,
+}:
+
+buildPythonPackage rec {
+  pname = "beacontools";
+  version = "2.1.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "citruz";
+    repo = "beacontools";
+    tag = "v${version}";
+    hash = "sha256-3a/HDssOqIfReSijRvmiXwuZjvWLJfDaDyUdA2vv/jA=";
+  };
+
+  build-system = [ setuptools ];
+
+  pythonRelaxDeps = [
+    "ahocorapy"
+  ];
+
+  dependencies = [
+    ahocorapy
+    construct
+  ];
+
+  optional-dependencies = {
+    scan = lib.optionals stdenv.hostPlatform.isLinux [ pybluez ];
+  };
+
+  pythonImportsCheck = [ "beacontools" ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  meta = {
+    changelog = "https://github.com/citruz/beacontools/releases/tag/${src.tag}";
+    description = "Python library for working with various types of Bluetooth LE Beacons";
+    homepage = "https://github.com/citruz/beacontools";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ dotlambda ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index cc05102e2f8d..8b08a9a7abfa 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1567,6 +1567,8 @@ self: super: with self; {
 
   bdffont = callPackage ../development/python-modules/bdffont { };
 
+  beacontools = callPackage ../development/python-modules/beacontools { };
+
   beaker = callPackage ../development/python-modules/beaker { };
 
   before-after = callPackage ../development/python-modules/before-after { };
