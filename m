From: "Tom Hubrecht" <tom@hubrecht.ovh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/17] pythonPackages.pywebpack: init at 2.0.0
Date: Sat, 04 May 2024 16:54:38 +0000
Message-ID: <309071.patch.8b8ad6f56348@nixpkgs.nixlore.dev>
In-Reply-To: <309071@nixpkgs.nixlore.dev>
References: <309071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309071/commits/8b8ad6f563481d20e72fc6692a55455bac834bb7
X-GitHub-Login: Tom-Hubrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pywebpack/default.nix      | 40 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/development/python-modules/pywebpack/default.nix

diff --git a/pkgs/development/python-modules/pywebpack/default.nix b/pkgs/development/python-modules/pywebpack/default.nix
new file mode 100644
index 000000000000..17bc2bac6cbb
--- /dev/null
+++ b/pkgs/development/python-modules/pywebpack/default.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  babel,
+  setuptools,
+  wheel,
+  pynpm,
+}:
+
+buildPythonPackage rec {
+  pname = "pywebpack";
+  version = "2.0.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "inveniosoftware";
+    repo = "pywebpack";
+    rev = "v${version}";
+    hash = "sha256-swIqm/TBmx4Mc/hC727TzP0xiFw1Tb3ATczpSKTgNqM=";
+  };
+
+  nativeBuildInputs = [
+    babel
+    setuptools
+    wheel
+  ];
+
+  propagatedBuildInputs = [ pynpm ];
+
+  pythonImportsCheck = [ "pywebpack" ];
+
+  meta = {
+    description = "Webpack integration layer for Python";
+    homepage = "https://github.com/inveniosoftware/pywebpack";
+    changelog = "https://github.com/inveniosoftware/pywebpack/blob/${src.rev}/CHANGES.rst";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ thubrecht ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e7e27283e30b..5af380c19b2a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12735,6 +12735,8 @@ self: super: with self; {
 
   pyweatherflowudp = callPackage ../development/python-modules/pyweatherflowudp { };
 
+  pywebpack = callPackage ../development/python-modules/pywebpack { };
+
   pywebpush = callPackage ../development/python-modules/pywebpush { };
 
   pywebview = callPackage ../development/python-modules/pywebview { };
