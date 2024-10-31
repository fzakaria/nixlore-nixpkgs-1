From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python312Packages.numpymaxflow: init at 0.0.7
Date: Thu, 31 Oct 2024 04:51:44 +0000
Message-ID: <352534.patch.57b61bafd4ca@nixpkgs.nixlore.dev>
In-Reply-To: <352534@nixpkgs.nixlore.dev>
References: <352534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352534/commits/57b61bafd4caa550b3ea047d5a7b0b1b347ab32f
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/numpymaxflow/default.nix   | 47 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/development/python-modules/numpymaxflow/default.nix

diff --git a/pkgs/development/python-modules/numpymaxflow/default.nix b/pkgs/development/python-modules/numpymaxflow/default.nix
new file mode 100644
index 000000000000..83fc852994ac
--- /dev/null
+++ b/pkgs/development/python-modules/numpymaxflow/default.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  buildPythonPackage,
+  pythonOlder,
+  fetchFromGitHub,
+  python,
+  numpy,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "numpymaxflow";
+  version = "0.0.7";
+  pyproject = true;
+
+  disabled = pythonOlder "3.9";
+
+  src = fetchFromGitHub {
+    owner = "masadcv";
+    repo = "numpymaxflow";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-s1Pbab3vK0Co1KQev+/4+IRqyLzqUXBixz4b0ndq+5k=";
+  };
+
+  postPatch = ''
+    substituteInPlace pyproject.toml --replace-fail "numpy==1.26.0" "numpy"
+  '';
+
+  build-system = [
+    numpy
+    setuptools
+  ];
+
+  dependencies = [ numpy ];
+
+  pythonImportsCheck = [ "numpymaxflow" ];
+
+  doCheck = false; # no tests
+
+  meta = {
+    description = "Numpy-based implementation of max-flow/min-cut (graphcut) for 2D/3D data";
+    homepage = "https://github.com/masadcv/numpymaxflow";
+    changelog = "https://github.com/masadcv/numpymaxflow/releases/tag/v${version}";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ bcdarwin ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 63be75ca0110..2b79a753fb66 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9267,6 +9267,8 @@ self: super: with self; {
   numpy_2 = callPackage ../development/python-modules/numpy/2.nix { };
   numpy = if self.pythonOlder "3.13" then numpy_1 else numpy_2;
 
+  numpymaxflow = callPackage ../development/python-modules/numpymaxflow { };
+
   numpy-groupies = callPackage ../development/python-modules/numpy-groupies { };
 
   numpy-stl = callPackage ../development/python-modules/numpy-stl { };
