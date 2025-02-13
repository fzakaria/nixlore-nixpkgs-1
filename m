From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 085/100] python312Packages.ipylab: init at 1.0.0
Date: Thu, 13 Feb 2025 22:06:46 +0000
Message-ID: <381874.patch.e1430b00098d@nixpkgs.nixlore.dev>
In-Reply-To: <381874@nixpkgs.nixlore.dev>
References: <381874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381874/commits/e1430b00098d8f83c3f560ebec309595f2f5651c
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ipylab/default.nix         | 50 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 52 insertions(+)
 create mode 100644 pkgs/development/python-modules/ipylab/default.nix

diff --git a/pkgs/development/python-modules/ipylab/default.nix b/pkgs/development/python-modules/ipylab/default.nix
new file mode 100644
index 000000000000..90c9b8a0ae1f
--- /dev/null
+++ b/pkgs/development/python-modules/ipylab/default.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  hatchling,
+  hatch-nodejs-version,
+  ipywidgets,
+  jupyterlab,
+}:
+
+buildPythonPackage rec {
+  pname = "ipylab";
+  version = "1.0.0";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-xPB0Sx+W1sRgW5hqpZ68zWRFG/cclIOgGat6UsVlYXA=";
+  };
+
+  build-system = [
+    hatchling
+    hatch-nodejs-version
+    jupyterlab
+  ];
+
+  env.HATCH_BUILD_NO_HOOKS = true;
+
+  dependencies = [
+    ipywidgets
+  ];
+
+  pythonImportsCheck = [ "ipylab" ];
+
+  # There are no tests
+  doCheck = false;
+
+  meta = {
+    description = "Control JupyterLab from Python notebooks.";
+    homepage = "https://github.com/jtpio/ipylab";
+    changelog = "https://github.com/jtpio/ipylab/releases/tag/v${version}";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ flokli ];
+    badPlatforms = [
+      # Unclear why it breaks on darwin only
+      # ModuleNotFoundError: No module named 'ipylab._version'
+      lib.systems.inspect.patterns.isDarwin
+    ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ac494ea9806f..fb7a6da9d98e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6492,6 +6492,8 @@ self: super: with self; {
 
   ipydatawidgets = callPackage ../development/python-modules/ipydatawidgets { };
 
+  ipylab = callPackage ../development/python-modules/ipylab { };
+
   ipynbname = callPackage ../development/python-modules/ipynbname { };
 
   ipyniivue = callPackage ../development/python-modules/ipyniivue { };
