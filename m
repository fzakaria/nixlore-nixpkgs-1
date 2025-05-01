From: "ferres" <justferres@yandex.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.nncf: init at 2.16.0
Date: Thu, 01 May 2025 23:18:03 +0000
Message-ID: <403486.patch.a9f9dbd1331d@nixpkgs.nixlore.dev>
In-Reply-To: <403486@nixpkgs.nixlore.dev>
References: <403486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403486/commits/a9f9dbd1331d6d5f6fb82fc9c472d0553a636744
X-GitHub-Login: ferrine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/nncf/default.nix           | 72 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 74 insertions(+)
 create mode 100644 pkgs/development/python-modules/nncf/default.nix

diff --git a/pkgs/development/python-modules/nncf/default.nix b/pkgs/development/python-modules/nncf/default.nix
new file mode 100644
index 000000000000..c8097344db52
--- /dev/null
+++ b/pkgs/development/python-modules/nncf/default.nix
@@ -0,0 +1,72 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+  jsonschema,
+  jstyleson,
+  natsort,
+  networkx,
+  ninja,
+  numpy,
+  openvino-telemetry,
+  packaging,
+  pandas,
+  psutil,
+  pydot,
+  pymoo,
+  rich,
+  safetensors,
+  scikit-learn,
+  scipy,
+  tabulate,
+}:
+
+buildPythonPackage rec {
+  pname = "nncf";
+  version = "2.16.0";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-FWSpuQk0bXhiX6ZF05e4LARsmpml++2TrlbG3aOeGuE=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    jsonschema
+    jstyleson
+    natsort
+    networkx
+    ninja
+    numpy
+    openvino-telemetry
+    packaging
+    pandas
+    psutil
+    pydot
+    pymoo
+    rich
+    safetensors
+    scikit-learn
+    scipy
+    tabulate
+  ];
+  # without extra plots
+  pythonRelaxDeps = [ "ninja" ];
+  pythonImportsCheck = [
+    "nncf"
+  ];
+  postPatch = ''
+    echo 'version = "${version}"' > custom_version.py
+  '';
+  meta = {
+    description = "Neural Networks Compression Framework";
+    homepage = "https://pypi.org/project/nncf/";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ ferrine ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d1aefbcc94be..e53bfb17a0dc 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9975,6 +9975,8 @@ self: super: with self; {
 
   nmapthon2 = callPackage ../development/python-modules/nmapthon2 { };
 
+  nncf = callPackage ../development/python-modules/nncf { };
+
   nnpdf = toPythonModule (pkgs.nnpdf.override { python3 = python; });
 
   nocasedict = callPackage ../development/python-modules/nocasedict { };
