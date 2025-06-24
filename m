From: "Amadej Kastelic" <amadejkastelic7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.cursedspace: init at 1.5.2
Date: Tue, 24 Jun 2025 12:18:46 +0000
Message-ID: <419544.patch.74fe3754ad74@nixpkgs.nixlore.dev>
In-Reply-To: <419544@nixpkgs.nixlore.dev>
References: <419544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419544/commits/74fe3754ad745414cc80f97652b897b8f7043c53
X-GitHub-Login: amadejkastelic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/cursedspace/default.nix    | 46 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/development/python-modules/cursedspace/default.nix

diff --git a/pkgs/development/python-modules/cursedspace/default.nix b/pkgs/development/python-modules/cursedspace/default.nix
new file mode 100644
index 000000000000..43f74342e7dd
--- /dev/null
+++ b/pkgs/development/python-modules/cursedspace/default.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitea,
+  docutils,
+  setuptools,
+  unittestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "cursedspace";
+  version = "1.5.2";
+  pyproject = true;
+
+  src = fetchFromGitea {
+    domain = "codeberg.org";
+    owner = "vonshednob";
+    repo = "cursedspace";
+    tag = "v${version}";
+    hash = "sha256-aqjVdjijfrmjeNsjHyYuWIbX9v65bGbQMcK0NahYKpc=";
+  };
+
+  build-system = [
+    docutils
+    setuptools
+  ];
+
+  nativeCheckInputs = [
+    unittestCheckHook
+  ];
+
+  unittestFlagsArray = [
+    "-s"
+    "tests"
+  ];
+
+  pythonImportsCheck = [ "cursedspace" ];
+
+  meta = {
+    description = "Python library/framework for TUI application on the basis of the curses package";
+    homepage = "https://vonshednob.cc/cursedspace/";
+    changelog = "https://codeberg.org/vonshednob/cursedspace/src/branch/main/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.amadejkastelic ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 91f8c089436f..ed45f837bd22 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3108,6 +3108,8 @@ self: super: with self; {
 
   curlify = callPackage ../development/python-modules/curlify { };
 
+  cursedspace = callPackage ../development/python-modules/cursedspace { };
+
   curtsies = callPackage ../development/python-modules/curtsies { };
 
   curvefitgui = callPackage ../development/python-modules/curvefitgui { };
