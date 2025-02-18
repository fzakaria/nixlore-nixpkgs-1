From: "Florian Agbuya" <fa@m-labs.ph>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pglive: init at 0.8.2
Date: Tue, 18 Feb 2025 05:57:35 +0000
Message-ID: <383022.patch.d07b582d44b7@nixpkgs.nixlore.dev>
In-Reply-To: <383022@nixpkgs.nixlore.dev>
References: <383022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383022/commits/d07b582d44b7436066149648a51066eb83c20106
X-GitHub-Login: fsagbuya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pglive/default.nix         | 53 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 55 insertions(+)
 create mode 100644 pkgs/development/python-modules/pglive/default.nix

diff --git a/pkgs/development/python-modules/pglive/default.nix b/pkgs/development/python-modules/pglive/default.nix
new file mode 100644
index 000000000000..d937e67d5c51
--- /dev/null
+++ b/pkgs/development/python-modules/pglive/default.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  poetry-core,
+  pyqtgraph,
+  numpy,
+  pyqt5,
+  pyqt6,
+  pyside6,
+}:
+
+buildPythonPackage rec {
+  pname = "pglive";
+  version = "0.8.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "domarm-comat";
+    repo = "pglive";
+    rev = "76185c40850b607d9a83843292748463fcaa8089";
+    hash = "sha256-/z4hpWqxW4WkHa9SXfu7UXHoNrVpbqR7+YbsRQUuEA8=";
+  };
+
+  build-system = [
+    poetry-core
+  ];
+
+  dependencies = [
+    pyqtgraph
+    numpy
+  ];
+
+  pythonRelaxDeps = [
+    "numpy"
+  ];
+
+  passthru.optional-dependencies = {
+    pyqt5 = [ pyqt5 ];
+    pyqt6 = [ pyqt6 ];
+    pyside6 = [ pyside6 ];
+  };
+
+  pythonImportsCheck = [ "pglive" ];
+
+  meta = {
+    changelog = "https://github.com/domarm-comat/pglive/releases/tag/v${version}";
+    description = "Live plot for PyqtGraph";
+    homepage = "https://github.com/domarm-comat/pglive";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fsagbuya ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 333f70755e08..4693506a9d6d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10381,6 +10381,8 @@ self: super: with self; {
 
   pglast = callPackage ../development/python-modules/pglast { };
 
+  pglive = callPackage ../development/python-modules/pglive { };
+
   pgpdump = callPackage ../development/python-modules/pgpdump { };
 
   pgpy = callPackage ../development/python-modules/pgpy { };
