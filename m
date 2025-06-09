From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.filesplit: init at 4.1.0
Date: Mon, 09 Jun 2025 23:04:55 +0000
Message-ID: <415441.patch.e523c2c69c6a@nixpkgs.nixlore.dev>
In-Reply-To: <415441@nixpkgs.nixlore.dev>
References: <415441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415441/commits/e523c2c69c6a559e34261253a026e4165f7f253a
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/filesplit/default.nix      | 30 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/development/python-modules/filesplit/default.nix

diff --git a/pkgs/development/python-modules/filesplit/default.nix b/pkgs/development/python-modules/filesplit/default.nix
new file mode 100644
index 000000000000..60d162d23f97
--- /dev/null
+++ b/pkgs/development/python-modules/filesplit/default.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "filesplit";
+  version = "4.1.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "ram-jayapalan";
+    repo = "filesplit";
+    tag = "v${version}";
+    hash = "sha256-QttXCK/IalnOVilWQaE0FYhFglQ1nXDLUX3nOFI5Vrc=";
+  };
+
+  build-system = [ setuptools ];
+
+  pythonImportsCheck = [ "filesplit" ];
+
+  meta = {
+    description = "Split file into multiple chunks based on the given size";
+    homepage = "https://github.com/ram-jayapalan/filesplit";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ emaryn ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1eb86b8cdcec..7b2d3cc1378e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4989,6 +4989,8 @@ self: super: with self; {
 
   files-to-prompt = callPackage ../development/python-modules/files-to-prompt { };
 
+  filesplit = callPackage ../development/python-modules/filesplit { };
+
   filetype = callPackage ../development/python-modules/filetype { };
 
   filterpy = callPackage ../development/python-modules/filterpy { };
