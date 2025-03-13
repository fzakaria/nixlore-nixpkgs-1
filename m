From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.webgui-jupyter-widgets: init at 0.2.31
Date: Thu, 13 Mar 2025 08:13:03 +0000
Message-ID: <389452.patch.41809dcb0b9c@nixpkgs.nixlore.dev>
In-Reply-To: <389452@nixpkgs.nixlore.dev>
References: <389452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389452/commits/41809dcb0b9c38a145591c65685e98de557cf32c
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../webgui-jupyter-widgets/default.nix        | 85 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 87 insertions(+)
 create mode 100644 pkgs/development/python-modules/webgui-jupyter-widgets/default.nix

diff --git a/pkgs/development/python-modules/webgui-jupyter-widgets/default.nix b/pkgs/development/python-modules/webgui-jupyter-widgets/default.nix
new file mode 100644
index 000000000000..d27068664587
--- /dev/null
+++ b/pkgs/development/python-modules/webgui-jupyter-widgets/default.nix
@@ -0,0 +1,85 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  jupyter-packaging,
+  jupyterlab,
+  notebook,
+  setuptools,
+  packaging,
+  yarnConfigHook,
+  fetchYarnDeps,
+  nodejs,
+  numpy,
+  jupyterlab-widgets,
+  ipywidgets,
+}:
+
+buildPythonPackage rec {
+  pname = "webgui-jupyter-widgets";
+  version = "0.2.31";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "CERBSim";
+    repo = "webgui_jupyter_widgets";
+    rev = "4d5b097a69c3a629a09871de340a853cd499bd30";
+    hash = "sha256-KcKDIfPGVyaByTMuOqXOCVIGfQpT5HHiJY+CAZpKwKU=";
+    fetchSubmodules = true;
+  };
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "jupyterlab==3.*" "jupyterlab>=3.0" \
+      --replace-fail "jupyter_packaging==0.7.9" "jupyter_packaging>=0.7.9"
+    substituteInPlace setup.py \
+      --replace-fail "install_npm" "#install_npm"
+  '';
+
+  webguiYarnOfflineCache = fetchYarnDeps {
+    yarnLock = src + "/webgui/yarn.lock";
+    hash = "sha256-dW5zbNOpawF64LAaHly02Xgsa8C4seFIXBJLwd8BTVo=";
+  };
+
+  preConfigure = ''
+    echo "building submodule webgui"
+    cd webgui
+    yarnOfflineCache=$webguiYarnOfflineCache runHook yarnConfigHook
+    yarn --offline run build
+    cd -
+  '';
+
+  yarnOfflineCache = fetchYarnDeps {
+    yarnLock = src + "/yarn.lock";
+    hash = "sha256-d6s8U7seUO1HWttxJV+1SosnAI6D4xlS5XSObOk3ezo=";
+  };
+
+  preBuild = ''
+    yarn --offline run build:prod
+  '';
+
+  build-system = [
+    nodejs
+    setuptools
+    notebook
+    jupyter-packaging
+    yarnConfigHook
+  ];
+
+  dependencies = [
+    numpy
+    jupyterlab
+    packaging
+    jupyterlab-widgets
+    ipywidgets
+  ];
+
+  pythonImportsCheck = [ "webgui_jupyter_widgets" ];
+
+  meta = {
+    description = "Jupyter widgetds library for webgui js visualization library";
+    homepage = "https://github.com/CERBSim/webgui_jupyter_widgets";
+    license = lib.licenses.lgpl2Only;
+    maintainers = with lib.maintainers; [ qbisi ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f9e04abda169..dafd4af3d0f9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18471,6 +18471,8 @@ self: super: with self; {
 
   webexteamssdk = callPackage ../development/python-modules/webexteamssdk { };
 
+  webgui-jupyter-widgets = callPackage ../development/python-modules/webgui-jupyter-widgets { };
+
   webmin-xmlrpc = callPackage ../development/python-modules/webmin-xmlrpc { };
 
   weblate-language-data = callPackage ../development/python-modules/weblate-language-data { };
