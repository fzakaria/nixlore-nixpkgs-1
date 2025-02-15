From: "Philip Wilk" <p.wilk@student.reading.ac.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyquerylist: init at 0-unstable-2025-03-03
Date: Sat, 15 Feb 2025 00:19:25 +0000
Message-ID: <382170.patch.218abf69722d@nixpkgs.nixlore.dev>
In-Reply-To: <382170@nixpkgs.nixlore.dev>
References: <382170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382170/commits/218abf69722d34b66f96d86ef7de2f8f3078f6f8
X-GitHub-Login: jadewilk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyquerylist/default.nix    | 50 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 52 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyquerylist/default.nix

diff --git a/pkgs/development/python-modules/pyquerylist/default.nix b/pkgs/development/python-modules/pyquerylist/default.nix
new file mode 100644
index 000000000000..17560e05400f
--- /dev/null
+++ b/pkgs/development/python-modules/pyquerylist/default.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  wheel,
+  tabulate,
+  coverage,
+  flake8,
+  pytest,
+  pytestCheckHook,
+  fetchpatch,
+}:
+buildPythonPackage rec {
+  pname = "pyquerylist";
+  version = "0-unstable-2025-03-03";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "markmuetz";
+    repo = "pyquerylist";
+    # no recent releases including the pytest rewrite
+    rev = "1de783a7eddbe0726c6bf49c90153f1130c18ef8";
+    hash = "sha256-ZhXFnzCKhcFPH8ayxwnDucD6v4E1y0jIk+3SeARAHlw=";
+  };
+
+  build-system = [
+    setuptools
+    wheel
+  ];
+
+  dependencies = [
+    tabulate
+  ];
+
+  pythonImportsCheck = [ "pyquerylist" ];
+
+  nativeCheckInputs = [
+    coverage
+    flake8
+    pytestCheckHook
+  ];
+
+  meta = {
+    description = "Extension of base Python list that you can query";
+    homepage = "https://github.com/markmuetz/pyquerylist";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ philipwilk ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 755147a1865e..1ed61faa27b4 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12691,6 +12691,8 @@ self: super: with self; {
 
   pyquery = callPackage ../development/python-modules/pyquery { };
 
+  pyquerylist = callPackage ../development/python-modules/pyquerylist { };
+
   pyquaternion = callPackage ../development/python-modules/pyquaternion { };
 
   pyquil = callPackage ../development/python-modules/pyquil { };
