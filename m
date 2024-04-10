From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.mesa-viz-tornado: init at 0.1.3
Date: Wed, 10 Apr 2024 11:55:35 +0000
Message-ID: <303086.patch.2cbccd0f8f41@nixpkgs.nixlore.dev>
In-Reply-To: <303086@nixpkgs.nixlore.dev>
References: <303086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303086/commits/2cbccd0f8f4170e447ad13258bcf90e57d2f3c1d
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../mesa-viz-tornado/default.nix              | 73 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 75 insertions(+)
 create mode 100644 pkgs/development/python-modules/mesa-viz-tornado/default.nix

diff --git a/pkgs/development/python-modules/mesa-viz-tornado/default.nix b/pkgs/development/python-modules/mesa-viz-tornado/default.nix
new file mode 100644
index 000000000000..4de0b5614121
--- /dev/null
+++ b/pkgs/development/python-modules/mesa-viz-tornado/default.nix
@@ -0,0 +1,73 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  fetchurl,
+  pythonOlder,
+  setuptools,
+  tornado,
+}:
+
+let
+  bootstrap_version = "5.1.3";
+  bootstrap = fetchurl {
+    url = "https://github.com/twbs/bootstrap/releases/download/v${bootstrap_version}/bootstrap-${bootstrap_version}-dist.zip";
+    hash = "sha256-vewp21DsjR7My3AgIrgj3wozPhBYFMJksyG9UYuJxyE=";
+  };
+  bootstrap_slider_version = "11.0.2";
+  bootstrap_slider = fetchurl {
+    url = "https://github.com/seiyria/bootstrap-slider/archive/refs/tags/v${bootstrap_slider_version}.zip";
+    hash = "sha256-EDoKX3SsPBiE1bi9Nc/Y/7tTNwBDMM2G9SoPkak3ddU=";
+  };
+  d3_version = "7.4.3";
+  d3 = fetchurl {
+    url = "https://cdnjs.cloudflare.com/ajax/libs/d3/${d3_version}/d3.min.js";
+    hash = "sha256-+MpQAOeqA18DtHk7JETZadE17KoMl0jCS89tlo6OWGM=";
+  };
+  chartjs_version = "3.6.1";
+  chartjs = fetchurl {
+    url = "https://cdn.jsdelivr.net/npm/chart.js@${chartjs_version}/dist/chart.min.js";
+    hash = "sha256-bj8JMRF/ShthPyTNKaHVG4LwnGL/KNnJ5CAASgZE99I=";
+  };
+in
+buildPythonPackage rec {
+  pname = "mesa-viz-tornado";
+  version = "0.1.3";
+  pyproject = true;
+
+  disabled = pythonOlder "3.8";
+
+  src = fetchFromGitHub {
+    owner = "projectmesa";
+    repo = "mesa-viz-tornado";
+    rev = "v${version}";
+    hash = "sha256-4KgHq2lm7o/Kv0vr1y2QvQ1erKZ4eEgo3quPU+GSQYk=";
+  };
+
+  postPatch = ''
+    sed -i "/urlretrieve/d" setup.py
+    cp ${bootstrap} bootstrap-${bootstrap_version}-dist.zip
+    cp ${bootstrap_slider} bootstrap-slider-${bootstrap_slider_version}.zip
+    cp ${d3} d3-${d3_version}.min.js
+    cp ${chartjs} chart-${chartjs_version}.min.js
+  '';
+
+  build-system = [ setuptools ];
+
+  dependencies = [ tornado ];
+
+  pythonImportsCheck = [
+    "mesa_viz_tornado.ModularVisualization"
+    "mesa_viz_tornado.modules"
+    "mesa_viz_tornado.UserParam"
+    "mesa_viz_tornado.TextVisualization"
+  ];
+
+  meta = {
+    changelog = "https://github.com/projectmesa/mesa-viz-tornado/releases/tag/v${version}";
+    description = "Tornado-based visualization framework for Mesa";
+    homepage = "https://github.com/projectmesa/mesa-viz-tornado";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ wegank ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d9a6001945e9..8c43c81cd074 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7287,6 +7287,8 @@ self: super: with self; {
 
   mesa = callPackage ../development/python-modules/mesa { };
 
+  mesa-viz-tornado = callPackage ../development/python-modules/mesa-viz-tornado { };
+
   meshcat = callPackage ../development/python-modules/meshcat { };
 
   meshio = callPackage ../development/python-modules/meshio { };
