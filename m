From: "Johan Herland" <johan@herland.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.holistic-trace-analysis: init at 0.5.0
Date: Wed, 02 Jul 2025 12:49:25 +0000
Message-ID: <421780.patch.9a6f247002c4@nixpkgs.nixlore.dev>
In-Reply-To: <421780@nixpkgs.nixlore.dev>
References: <421780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421780/commits/9a6f247002c4ad1261de0df5a640ce86761b2221
X-GitHub-Login: jherland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../holistic-trace-analysis/default.nix       | 49 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/development/python-modules/holistic-trace-analysis/default.nix

diff --git a/pkgs/development/python-modules/holistic-trace-analysis/default.nix b/pkgs/development/python-modules/holistic-trace-analysis/default.nix
new file mode 100644
index 000000000000..1e977ccf99c7
--- /dev/null
+++ b/pkgs/development/python-modules/holistic-trace-analysis/default.nix
@@ -0,0 +1,49 @@
+{
+  buildPythonPackage,
+  fetchFromGitHub,
+  jupyterlab,
+  lib,
+  numpy,
+  pandas,
+  plotly,
+  pydot,
+  pytestCheckHook,
+  setuptools,
+  torch,
+}:
+
+buildPythonPackage rec {
+  pname = "HolisticTraceAnalysis";
+  version = "0.5.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "facebookresearch";
+    repo = "HolisticTraceAnalysis";
+    tag = "v${version}";
+    hash = "sha256-3DuoP9gQ0vLlAAJ2uWw/oOEH/DTbn2xulzvqk4W3BiY=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    jupyterlab
+    numpy
+    pandas
+    plotly
+    pydot
+    torch
+  ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "hta" ];
+
+  meta = {
+    description = "Performance analysis tool to identify bottlenecks in distributed training workloads";
+    homepage = "https://github.com/facebookresearch/HolisticTraceAnalysis";
+    changelog = "https://github.com/facebookresearch/HolisticTraceAnalysis/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ jherland ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5d3262b216a4..cfe38fe9f657 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6505,6 +6505,8 @@ self: super: with self; {
 
   holidays = callPackage ../development/python-modules/holidays { };
 
+  holistic-trace-analysis = callPackage ../development/python-modules/holistic-trace-analysis { };
+
   hologram = callPackage ../development/python-modules/hologram { };
 
   holoviews = callPackage ../development/python-modules/holoviews { };
