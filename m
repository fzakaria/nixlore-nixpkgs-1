From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] python312Packages.pydemumble: init at 0.0.1
Date: Fri, 28 Feb 2025 18:31:51 +0000
Message-ID: <385864.patch.0ba7a1b3de52@nixpkgs.nixlore.dev>
In-Reply-To: <385864@nixpkgs.nixlore.dev>
References: <385864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385864/commits/0ba7a1b3de52de52c98e3a103a46baa9d6172a45
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/angr/pydemumble
---
 .../python-modules/pydemumble/default.nix     | 57 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 59 insertions(+)
 create mode 100644 pkgs/development/python-modules/pydemumble/default.nix

diff --git a/pkgs/development/python-modules/pydemumble/default.nix b/pkgs/development/python-modules/pydemumble/default.nix
new file mode 100644
index 000000000000..7ba9ac39d3e8
--- /dev/null
+++ b/pkgs/development/python-modules/pydemumble/default.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  scikit-build-core,
+  cmake,
+  pytestCheckHook,
+  ninja,
+}:
+
+buildPythonPackage rec {
+  pname = "pydemumble";
+  version = "0.0.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "angr";
+    repo = "pydemumble";
+    tag = "v${version}";
+    hash = "sha256-JAUMTOYGHu64L0zLK2dzf0poHrGGiE29WoAR5kRsR+s=";
+    fetchSubmodules = true;
+  };
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail \
+        ', "nanobind >=1.3.2"' \
+        ""
+  '';
+
+  build-system = [
+    scikit-build-core
+  ];
+
+  dontUseCmakeConfigure = true;
+  nativeBuildInputs = [
+    cmake
+    ninja
+  ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pytestFlagsArray = [ "tests/" ];
+
+  pythonImportsCheck = [ "pydemumble" ];
+
+  meta = {
+    description = "demumble wrapper library";
+    longDescription = ''
+      Python wrapper library for demumble; demumble is a tool to
+      demangle C++, Rust, and Swift symbol names.
+    '';
+    homepage = "https://github.com/angr/pydemumble";
+    license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [ pbsds ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 03cb6209507a..104a01b2041b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11902,6 +11902,8 @@ self: super: with self; {
 
   pydenticon = callPackage ../development/python-modules/pydenticon { };
 
+  pydemumble = callPackage ../development/python-modules/pydemumble { };
+
   pydeps = callPackage ../development/python-modules/pydeps {
     inherit (pkgs) graphviz;
   };
