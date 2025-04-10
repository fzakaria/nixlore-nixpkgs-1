From: "kayagokalp" <kayagokalp123@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] condense-json: init at 0.1.2
Date: Thu, 10 Apr 2025 06:28:58 +0000
Message-ID: <397599.patch.d9a095f1ac7f@nixpkgs.nixlore.dev>
In-Reply-To: <397599@nixpkgs.nixlore.dev>
References: <397599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397599/commits/d9a095f1ac7f42585d95dd1d6d47085bddef3776
X-GitHub-Login: kayagokalp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/condense-json/default.nix  | 39 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/development/python-modules/condense-json/default.nix

diff --git a/pkgs/development/python-modules/condense-json/default.nix b/pkgs/development/python-modules/condense-json/default.nix
new file mode 100644
index 000000000000..913a8d4372d5
--- /dev/null
+++ b/pkgs/development/python-modules/condense-json/default.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "condense-json";
+  version = "0.1.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "simonw";
+    repo = "condense-json";
+    tag = version;
+    hash = "sha256-eZ8d8N7k8VL7dFkORHmp7JmHM1/11Km8BCriWw/LiwE=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "condense_json" ];
+
+  meta = {
+    description = "Python utility for condensing JSON into a more compact format";
+    homepage = "https://github.com/simonw/condense-json";
+    changelog = "https://github.com/simonw/condense-json/releases/tag/${version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ ];
+    platforms = lib.platforms.all;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 442976c40a3b..64443c1a2b42 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2735,6 +2735,8 @@ self: super: with self; {
 
   conda-package-streaming = callPackage ../development/python-modules/conda-package-streaming { };
 
+  condense-json = callPackage ../development/python-modules/condense-json { };
+
   conduit = callPackage ../development/python-modules/conduit { };
 
   conduit-mpi = callPackage ../development/python-modules/conduit { mpiSupport = true; };
