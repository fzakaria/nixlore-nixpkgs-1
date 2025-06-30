From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.conda-souschef: init at 2.2.3
Date: Mon, 30 Jun 2025 17:48:10 +0000
Message-ID: <421301.patch.e3487fa19e92@nixpkgs.nixlore.dev>
In-Reply-To: <421301@nixpkgs.nixlore.dev>
References: <421301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421301/commits/e3487fa19e92b6a20e48c5001277cf00f3005276
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/conda-souschef/default.nix | 43 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/development/python-modules/conda-souschef/default.nix

diff --git a/pkgs/development/python-modules/conda-souschef/default.nix b/pkgs/development/python-modules/conda-souschef/default.nix
new file mode 100644
index 000000000000..b40d05cef330
--- /dev/null
+++ b/pkgs/development/python-modules/conda-souschef/default.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  setuptools-scm,
+  ruamel-yaml,
+  ruamel-yaml-jinja2,
+  nix-update-script,
+}:
+
+buildPythonPackage rec {
+  pname = "conda-souschef";
+  version = "2.2.3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "marcelotrevisani";
+    repo = "souschef";
+    tag = "v${version}";
+    hash = "sha256-CxlXwZH1BQq4rZ+jVExd2IZqtyexC9f8Xj4glSY8dkI=";
+  };
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+  dependencies = [
+    ruamel-yaml
+    ruamel-yaml-jinja2
+  ];
+
+  pythonImportsCheck = [ "souschef" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Library to easily manipulate conda recipes";
+    homepage = "https://github.com/marcelotrevisani/souschef";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ pandapip1 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index bcea3d6c4249..e8b882e15e13 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2841,6 +2841,8 @@ self: super: with self; {
 
   conda-package-streaming = callPackage ../development/python-modules/conda-package-streaming { };
 
+  conda-souschef = callPackage ../development/python-modules/conda-souschef { };
+
   condense-json = callPackage ../development/python-modules/condense-json { };
 
   conduit = callPackage ../development/python-modules/conduit { };
