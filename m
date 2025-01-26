From: "Jacob Koziej" <jacobkoziej@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.miss-hit-core: init at 0.9.44
Date: Sun, 26 Jan 2025 06:59:57 +0000
Message-ID: <376902.patch.c1dc9af8778d@nixpkgs.nixlore.dev>
In-Reply-To: <376902@nixpkgs.nixlore.dev>
References: <376902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376902/commits/c1dc9af8778d7a250149dde8ac2449e3e8ee3ad8
X-GitHub-Login: jacobkoziej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/miss-hit-core/default.nix  | 66 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 68 insertions(+)
 create mode 100644 pkgs/development/python-modules/miss-hit-core/default.nix

diff --git a/pkgs/development/python-modules/miss-hit-core/default.nix b/pkgs/development/python-modules/miss-hit-core/default.nix
new file mode 100644
index 000000000000..16791600d35b
--- /dev/null
+++ b/pkgs/development/python-modules/miss-hit-core/default.nix
@@ -0,0 +1,66 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pythonOlder,
+  pytestCheckHook,
+  coverage,
+  python,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "miss-hit-core";
+  version = "0.9.44";
+  pyproject = true;
+
+  disabled = pythonOlder "3.7";
+
+  src = fetchFromGitHub {
+    owner = "florianschanda";
+    repo = "miss_hit";
+    tag = version;
+    hash = "sha256-dJZIleDWmdarhmxoKvQxWvI/Tmx9pSCNlgFXj5NFIUc=";
+  };
+
+  build-system = [ setuptools ];
+
+  configurePhase = ''
+    runHook preConfigure
+
+    cp setup_gpl.py setup.py
+    mkdir -p miss_hit_core/resources/assets
+    cp docs/style.css miss_hit_core/resources
+    cp docs/assets/* miss_hit_core/resources/assets
+
+    runHook postConfigure
+  '';
+
+  nativeCheckInputs = [
+    coverage
+  ];
+
+  checkPhase = ''
+    runHook preCheck
+
+    cd tests
+    ${python.interpreter} ./run.py --suite=style
+    ${python.interpreter} ./run.py --suite=metrics
+
+    runHook postCheck
+  '';
+
+  pythonImportsCheck = [
+    "miss_hit_core"
+  ];
+
+  meta = {
+    description = "Code formatting and code metrics for programs written in the MATLAB/Simulink and Octave languages";
+    homepage = "https://misshit.org/";
+    changelog = "https://github.com/florianschanda/miss_hit/releases/tag/${version}";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [
+      jacobkoziej
+    ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ff3cd8bb7b51..5b77a3ae1d33 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8254,6 +8254,8 @@ self: super: with self; {
 
   misoc = callPackage ../development/python-modules/misoc { };
 
+  miss-hit-core = callPackage ../development/python-modules/miss-hit-core { };
+
   mistletoe = callPackage ../development/python-modules/mistletoe { };
 
   mistune = callPackage ../development/python-modules/mistune { };
