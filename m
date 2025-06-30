From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.ruamel-yaml-jinja2: init at 0.2.7
Date: Mon, 30 Jun 2025 17:48:09 +0000
Message-ID: <421301.patch.8219c0e8d0bb@nixpkgs.nixlore.dev>
In-Reply-To: <421301@nixpkgs.nixlore.dev>
References: <421301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421301/commits/8219c0e8d0bbefe6eaceae2056f1c4bcb7cdd1c8
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ruamel-yaml-jinja2/default.nix            | 39 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/development/python-modules/ruamel-yaml-jinja2/default.nix

diff --git a/pkgs/development/python-modules/ruamel-yaml-jinja2/default.nix b/pkgs/development/python-modules/ruamel-yaml-jinja2/default.nix
new file mode 100644
index 000000000000..4aedebf0acd7
--- /dev/null
+++ b/pkgs/development/python-modules/ruamel-yaml-jinja2/default.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchhg,
+  setuptools,
+  setuptools-scm,
+  ruamel-yaml,
+  nix-update-script,
+}:
+
+buildPythonPackage rec {
+  pname = "ruamel-yaml-jinja2";
+  version = "0.2.7";
+  pyproject = true;
+
+  src = fetchhg {
+    url = "http://hg.code.sf.net/p/ruamel-yaml-jinja2/code";
+    #tag = version;
+    rev = version;
+    hash = "sha256-OxhgSIgzoh8k/NO9tCvqi8ONXLrBYSzPgZ9SEsIsT4k=";
+  };
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+  dependencies = [ ruamel-yaml ];
+
+  pythonImportsCheck = [ "ruamel.yaml" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Ruamel YAML plugin that supports Jinja2 templates";
+    homepage = "https://sourceforge.net/projects/ruamel-yaml-jinja2/";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ pandapip1 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3aa1ac9f8bfd..bcea3d6c4249 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15792,6 +15792,8 @@ self: super: with self; {
 
   ruamel-yaml-clib = callPackage ../development/python-modules/ruamel-yaml-clib { };
 
+  ruamel-yaml-jinja2 = callPackage ../development/python-modules/ruamel-yaml-jinja2 { };
+
   ruamel-yaml-string = callPackage ../development/python-modules/ruamel-yaml-string { };
 
   rubicon-objc = callPackage ../development/python-modules/rubicon-objc { };
