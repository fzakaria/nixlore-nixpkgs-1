From: "Nils" <mail@nils.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] plover-stroke: init at 1.1.0
Date: Sat, 01 Mar 2025 23:23:22 +0000
Message-ID: <386254.patch.2d397f00aa06@nixpkgs.nixlore.dev>
In-Reply-To: <386254@nixpkgs.nixlore.dev>
References: <386254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386254/commits/2d397f00aa06c16de13122387665d9133692a62d
X-GitHub-Login: nilscc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/plover-stroke/default.nix  | 32 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/development/python-modules/plover-stroke/default.nix

diff --git a/pkgs/development/python-modules/plover-stroke/default.nix b/pkgs/development/python-modules/plover-stroke/default.nix
new file mode 100644
index 000000000000..17ed1802d9d1
--- /dev/null
+++ b/pkgs/development/python-modules/plover-stroke/default.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "plover-stroke";
+  version = "1.1.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    inherit pname version;
+    owner = "openstenoproject";
+    repo = "plover_stroke";
+    rev = "${version}";
+    hash = "sha256-A75OMzmEn0VmDAvmQCp6/7uptxzwWJTwsih3kWlYioA=";
+  };
+
+  nativeBuildInputs = [ setuptools ];
+
+  pythonImportsCheck = [ "plover_stroke" ];
+
+  meta = with lib; {
+    description = "Helper class for working with steno strokes.";
+    license = licenses.gpl2;
+    maintainers = with maintainers; [
+      nilscc
+    ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1bb4bd63ae6a..fc6b005511ad 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11127,6 +11127,8 @@ self: super: with self; {
 
   plotnine = callPackage ../development/python-modules/plotnine { };
 
+  plover-stroke = callPackage ../development/python-modules/plover-stroke { };
+
   pluggy = callPackage ../development/python-modules/pluggy { };
 
   plugincode = callPackage ../development/python-modules/plugincode { };
