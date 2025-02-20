From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.lida: init at 0.0.14
Date: Thu, 20 Feb 2025 18:42:04 +0000
Message-ID: <383724.patch.c2bcbbd44fc3@nixpkgs.nixlore.dev>
In-Reply-To: <383724@nixpkgs.nixlore.dev>
References: <383724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383724/commits/c2bcbbd44fc3b76cb2123dc50615d95cd7419e72
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/lida/default.nix           | 108 ++++++++++++++++++
 .../python-modules/lida/rw_data.patch         |  16 +++
 pkgs/top-level/python-packages.nix            |   2 +
 3 files changed, 126 insertions(+)
 create mode 100644 pkgs/development/python-modules/lida/default.nix
 create mode 100644 pkgs/development/python-modules/lida/rw_data.patch

diff --git a/pkgs/development/python-modules/lida/default.nix b/pkgs/development/python-modules/lida/default.nix
new file mode 100644
index 000000000000..197f8292e87f
--- /dev/null
+++ b/pkgs/development/python-modules/lida/default.nix
@@ -0,0 +1,108 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+  setuptools-scm,
+  altair,
+  fastapi,
+  geopandas,
+  kaleido,
+  llmx,
+  matplotlib,
+  matplotlib-venn,
+  networkx,
+  numpy,
+  pandas,
+  plotly,
+  plotnine,
+  pydantic,
+  python-multipart,
+  scipy,
+  seaborn,
+  statsmodels,
+  typer,
+  uvicorn,
+  wordcloud,
+  peacasso,
+  basemap,
+  basemap-data-hires,
+  geopy,
+}:
+
+buildPythonPackage rec {
+  pname = "lida";
+  version = "0.0.14";
+  pyproject = true;
+
+  # No releases or tags are available in https://github.com/microsoft/lida
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-/az6hS8rNPxb8cDiz9SOyUBi/X48r9prJNFUnx1wPHM=";
+  };
+
+  patches = [
+    # The upstream places the data path under the py file's own directory.
+    # However, since `/nix/store` is read-only, we patch it to the user's home directory.
+    ./rw_data.patch
+  ];
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  dependencies = [
+    altair
+    fastapi
+    geopandas
+    kaleido
+    llmx
+    matplotlib
+    matplotlib-venn
+    networkx
+    numpy
+    pandas
+    plotly
+    plotnine
+    pydantic
+    python-multipart
+    scipy
+    seaborn
+    statsmodels
+    typer
+    uvicorn
+    wordcloud
+  ];
+
+  optional-dependencies = {
+    infographics = [
+      peacasso
+    ];
+    tools = [
+      basemap
+      basemap-data-hires
+      geopy
+    ];
+    transformers = [
+      llmx
+    ];
+    web = [
+      fastapi
+      uvicorn
+    ];
+  };
+
+  # require network
+  doCheck = false;
+
+  pythonImportsCheck = [ "lida" ];
+
+  meta = {
+    description = "Automatic Generation of Visualizations and Infographics using Large Language Models";
+    homepage = "https://github.com/microsoft/lida";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ moraxyc ];
+    mainProgram = "lida";
+  };
+}
diff --git a/pkgs/development/python-modules/lida/rw_data.patch b/pkgs/development/python-modules/lida/rw_data.patch
new file mode 100644
index 000000000000..f33e50633296
--- /dev/null
+++ b/pkgs/development/python-modules/lida/rw_data.patch
@@ -0,0 +1,16 @@
+diff --git a/lida/web/app.py b/lida/web/app.py
+index 32046a3..599ae07 100644
+--- a/lida/web/app.py
++++ b/lida/web/app.py
+@@ -34,8 +34,9 @@ app.mount("/api", api)
+ 
+ root_file_path = os.path.dirname(os.path.abspath(__file__))
+ static_folder_root = os.path.join(root_file_path, "ui")
+-files_static_root = os.path.join(root_file_path, "files/")
+-data_folder = os.path.join(root_file_path, "files/data")
++home_dir = os.path.expanduser("~")
++files_static_root = os.path.join(home_dir, ".lida/files")
++data_folder = os.path.join(files_static_root, "data")
+ os.makedirs(data_folder, exist_ok=True)
+ os.makedirs(files_static_root, exist_ok=True)
+ os.makedirs(static_folder_root, exist_ok=True)
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6304c7fb628c..ba7c93fc316b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7615,6 +7615,8 @@ self: super: with self; {
 
   license-expression = callPackage ../development/python-modules/license-expression { };
 
+  lida = callPackage ../development/python-modules/lida { };
+
   lief = (toPythonModule (pkgs.lief.override {
     inherit python;
   })).py;
