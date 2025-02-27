From: "h3cth0r" <hectorsucre13@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.wrapcco: init at 0.1.3
Date: Thu, 27 Feb 2025 23:49:06 +0000
Message-ID: <385673.patch.d8320b4ace82@nixpkgs.nixlore.dev>
In-Reply-To: <385673@nixpkgs.nixlore.dev>
References: <385673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385673/commits/d8320b4ace821f55feead213589642fb5eea38c0
X-GitHub-Login: H3cth0r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/wrapcco/default.nix        | 36 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/development/python-modules/wrapcco/default.nix

diff --git a/pkgs/development/python-modules/wrapcco/default.nix b/pkgs/development/python-modules/wrapcco/default.nix
new file mode 100644
index 000000000000..b3771fdb2073
--- /dev/null
+++ b/pkgs/development/python-modules/wrapcco/default.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  numpy,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "wrapcco";
+  version = "0.1.3";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-nts5cujixB+PfAf9Fk7kOXW4BeI/0q5GYTthCI76ZOA=";
+  };
+
+  build-system = [ setuptools ];
+  dependencies = [
+    numpy
+    setuptools
+  ];
+
+  # require non trivial test setup
+  doCheck = false;
+
+  pythonImportsCheck = [ "wrapcco" ];
+
+  meta = {
+    description = "Supercharge Python with C++ extensions!";
+    homepage = "https://github.com/H3cth0r/wrapc.co";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ h3cth0r ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9867ff038b73..ee4fdb6dabfd 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18460,6 +18460,8 @@ self: super: with self; {
 
   worldengine = callPackage ../development/python-modules/worldengine { };
 
+  wrapcco = callPackage ../development/python-modules/wrapcco { };
+
   wrapio = callPackage ../development/python-modules/wrapio { };
 
   wrapt = callPackage ../development/python-modules/wrapt { };
