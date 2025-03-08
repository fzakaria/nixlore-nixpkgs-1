From: "jayrovacsek" <jay@rovacsek.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.dtfabric: init at 20230520
Date: Sat, 08 Mar 2025 22:08:16 +0000
Message-ID: <388306.patch.84b4273cc88f@nixpkgs.nixlore.dev>
In-Reply-To: <388306@nixpkgs.nixlore.dev>
References: <388306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388306/commits/84b4273cc88f8aaf65fd809bd249204100a69304
X-GitHub-Login: JayRovacsek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/dtfabric/default.nix       | 43 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/development/python-modules/dtfabric/default.nix

diff --git a/pkgs/development/python-modules/dtfabric/default.nix b/pkgs/development/python-modules/dtfabric/default.nix
new file mode 100644
index 000000000000..f0fc0b105035
--- /dev/null
+++ b/pkgs/development/python-modules/dtfabric/default.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  python,
+  pyyaml,
+  setuptools,
+}:
+buildPythonPackage rec {
+  pname = "dtfabric";
+  version = "20230520";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-rJPBEe/eAQ7OPPZHeFbomkb8ca3WTheDhs/ic6GohVM=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    pyyaml
+  ];
+
+  pythonRemoveDeps = [
+    "pip"
+  ];
+
+  checkPhase = ''
+    runHook preCheck
+    ${python.interpreter} run_tests.py
+    runHook postCheck
+  '';
+
+  meta = {
+    changelog = "https://github.com/libyal/dtfabric/releases/tag/${version}";
+    description = "Project to manage data types and structures, as used in the libyal projects";
+    downloadPage = "https://github.com/libyal/dtfabric/releases";
+    homepage = "https://github.com/libyal/dtfabric";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.jayrovacsek ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3da85187ea93..8065d14c5f85 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4006,6 +4006,8 @@ self: super: with self; {
 
   dsnap = callPackage ../development/python-modules/dsnap { };
 
+  dtfabric = callPackage ../development/python-modules/dtfabric { };
+
   dtlssocket = callPackage ../development/python-modules/dtlssocket { };
 
   dtschema = callPackage ../development/python-modules/dtschema { };
