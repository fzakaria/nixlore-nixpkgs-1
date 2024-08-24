From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/23] python3Packages.sphinx-click: init at 5.0.1
Date: Sat, 24 Aug 2024 11:26:32 +0000
Message-ID: <336992.patch.81e7b493a9cd@nixpkgs.nixlore.dev>
In-Reply-To: <336992@nixpkgs.nixlore.dev>
References: <336992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336992/commits/81e7b493a9cdcb099c787ca67d8947d8bac1727b
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/sphinx-click/default.nix   | 45 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/python-modules/sphinx-click/default.nix

diff --git a/pkgs/development/python-modules/sphinx-click/default.nix b/pkgs/development/python-modules/sphinx-click/default.nix
new file mode 100644
index 000000000000..8103fb080879
--- /dev/null
+++ b/pkgs/development/python-modules/sphinx-click/default.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  click,
+  docutils,
+  pbr,
+  setuptools,
+  sphinx,
+}:
+
+buildPythonPackage rec {
+  pname = "sphinx-click";
+  version = "5.0.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "click-contrib";
+    repo = "sphinx-click";
+    rev = version;
+    hash = "sha256-RL/e6eN9/8Baqq6Q0rU/b1ZJWt0LAeLzmfyOgDPbvnw=";
+  };
+
+  env.PBR_VERSION = version;
+
+  build-system = [
+    setuptools
+    pbr
+  ];
+
+  propagatedBuildInputs = [
+    click
+    docutils
+    sphinx
+  ];
+
+  pythonImportsCheck = [ "sphinx_click" ];
+
+  meta = {
+    description = "A Sphinx plugin to automatically document click-based applications";
+    homepage = "https://github.com/click-contrib/sphinx-click";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ nim65s ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4a1da13277d0..b748c41f76ad 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14846,6 +14846,8 @@ self: super: with self; {
 
   sphinx-book-theme = callPackage ../development/python-modules/sphinx-book-theme { };
 
+  sphinx-click = callPackage ../development/python-modules/sphinx-click { };
+
   sphinx-codeautolink = callPackage ../development/python-modules/sphinx-codeautolink { };
 
   sphinx-comments = callPackage ../development/python-modules/sphinx-comments { };
