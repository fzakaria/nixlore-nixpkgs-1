From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/23] python3Packages.sphinx-collapse: init at 0.1.3
Date: Sat, 24 Aug 2024 11:26:33 +0000
Message-ID: <336992.patch.9b9e91f771e7@nixpkgs.nixlore.dev>
In-Reply-To: <336992@nixpkgs.nixlore.dev>
References: <336992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336992/commits/9b9e91f771e719866fb5f6048fc6e2553cec151d
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../sphinx-collapse/default.nix               | 34 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/development/python-modules/sphinx-collapse/default.nix

diff --git a/pkgs/development/python-modules/sphinx-collapse/default.nix b/pkgs/development/python-modules/sphinx-collapse/default.nix
new file mode 100644
index 000000000000..9bbc6edb3394
--- /dev/null
+++ b/pkgs/development/python-modules/sphinx-collapse/default.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  flit-core,
+  sphinx,
+}:
+
+buildPythonPackage rec {
+  pname = "sphinx-collapse";
+  version = "0.1.3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "dgarcia360";
+    repo = "sphinx-collapse";
+    rev = version;
+    hash = "sha256-ehKtXqq7FPrEKg5o8+61xLFMnD+5d7fHYXYeT+PkHWk=";
+  };
+
+  build-system = [ flit-core ];
+
+  checkInputs = [ sphinx ];
+
+  pythonImportsCheck = [ "sphinx_collapse" ];
+
+  meta = {
+    description = "Sphinx extension to hide large amounts of content";
+    homepage = "https://github.com/dgarcia360/sphinx-collapse";
+    changelog = "https://github.com/dgarcia360/sphinx-collapse/blob/${src.rev}/CHANGELOG.rst";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ nim65s ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b748c41f76ad..015db19809fc 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14850,6 +14850,8 @@ self: super: with self; {
 
   sphinx-codeautolink = callPackage ../development/python-modules/sphinx-codeautolink { };
 
+  sphinx-collapse = callPackage ../development/python-modules/sphinx-collapse { };
+
   sphinx-comments = callPackage ../development/python-modules/sphinx-comments { };
 
   sphinx-design = callPackage ../development/python-modules/sphinx-design { };
