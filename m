From: "mart-mihkel" <mart.mihkel.aun@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.jupyterlab-vim: init at 4.1.4
Date: Fri, 21 Feb 2025 10:42:19 +0000
Message-ID: <383891.patch.f8f7f45376b9@nixpkgs.nixlore.dev>
In-Reply-To: <383891@nixpkgs.nixlore.dev>
References: <383891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383891/commits/f8f7f45376b9266f4911f8d813451af263ba4573
X-GitHub-Login: mart-mihkel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  6 +++
 .../python-modules/jupyterlab-vim/default.nix | 41 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 49 insertions(+)
 create mode 100644 pkgs/development/python-modules/jupyterlab-vim/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 940d7a59b496..3700c63d4e66 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -15481,6 +15481,12 @@
     githubId = 33522919;
     name = "Marshall Arruda";
   };
+  mart-mihkel = {
+    email = "mart.mihkel.aun@gmail.com";
+    github = "mart-mihkel";
+    githubId = 73405010;
+    name = "Mart-Mihkel Aun";
+  };
   martijnvermaat = {
     email = "martijn@vermaat.name";
     github = "martijnvermaat";
diff --git a/pkgs/development/python-modules/jupyterlab-vim/default.nix b/pkgs/development/python-modules/jupyterlab-vim/default.nix
new file mode 100644
index 000000000000..6fa64f240d43
--- /dev/null
+++ b/pkgs/development/python-modules/jupyterlab-vim/default.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  hatchling,
+  hatch-jupyter-builder,
+  hatch-nodejs-version,
+  jupyterlab,
+}:
+
+buildPythonPackage rec {
+  pname = "jupyterlab-vim";
+  version = "4.1.4";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "jupyterlab_vim";
+    inherit version;
+    hash = "sha256-q/KJGq+zLwy5StmDIa5+vL4Mq+Uj042A1WnApQuFIlo=";
+  };
+
+  build-system = [
+    hatchling
+    hatch-jupyter-builder
+    hatch-nodejs-version
+  ];
+
+  dependencies = [ jupyterlab ];
+  pythonImportsCheck = [ "jupyterlab_vim" ];
+
+  # has no tests
+  doCheck = false;
+
+  meta = with lib; {
+    description = "Vim notebook cell bindings for JupyterLab";
+    homepage = "https://github.com/jupyterlab-contrib/jupyterlab-vim";
+    license = licenses.mit;
+    platforms = platforms.all;
+    maintainers = with maintainers; [ mart-mihkel ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7c327b248ad7..0f828065e483 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7476,6 +7476,8 @@ self: super: with self; {
 
   jupyterlab-server = callPackage ../development/python-modules/jupyterlab-server { };
 
+  jupyterlab-vim = callPackage ../development/python-modules/jupyterlab-vim { };
+
   jupyterlab-widgets = callPackage ../development/python-modules/jupyterlab-widgets { };
 
   jupytext = callPackage ../development/python-modules/jupytext { };
