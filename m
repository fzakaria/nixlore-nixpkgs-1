From: "Jacob Koziej" <jacobkoziej@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.miss-hit: init at 0.9.44
Date: Sun, 26 Jan 2025 06:59:58 +0000
Message-ID: <376902.patch.de86157b276b@nixpkgs.nixlore.dev>
In-Reply-To: <376902@nixpkgs.nixlore.dev>
References: <376902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376902/commits/de86157b276b626504a661b4b30df7d7cd15a70b
X-GitHub-Login: jacobkoziej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/miss-hit/default.nix       | 67 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 69 insertions(+)
 create mode 100644 pkgs/development/python-modules/miss-hit/default.nix

diff --git a/pkgs/development/python-modules/miss-hit/default.nix b/pkgs/development/python-modules/miss-hit/default.nix
new file mode 100644
index 000000000000..9bd34bb606e8
--- /dev/null
+++ b/pkgs/development/python-modules/miss-hit/default.nix
@@ -0,0 +1,67 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pythonOlder,
+  pytestCheckHook,
+  coverage,
+  miss-hit-core,
+  python,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "miss-hit";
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
+  dependencies = [
+    miss-hit-core
+  ];
+
+  configurePhase = ''
+    runHook preConfigure
+
+    cp setup_agpl.py setup.py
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
+    ${python.interpreter} ./run.py
+
+    runHook postCheck
+  '';
+
+  pythonImportsCheck = [
+    "miss_hit"
+  ];
+
+  meta = {
+    description = "Static analysis and other utilities for programs written in the MATLAB/Simulink and Octave languages";
+    homepage = "https://misshit.org/";
+    changelog = "https://github.com/florianschanda/miss_hit/releases/tag/${version}";
+    license = lib.licenses.agpl3Plus;
+    maintainers = with lib.maintainers; [
+      jacobkoziej
+    ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5b77a3ae1d33..e6063f70c8ee 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8254,6 +8254,8 @@ self: super: with self; {
 
   misoc = callPackage ../development/python-modules/misoc { };
 
+  miss-hit = callPackage ../development/python-modules/miss-hit { };
+
   miss-hit-core = callPackage ../development/python-modules/miss-hit-core { };
 
   mistletoe = callPackage ../development/python-modules/mistletoe { };
