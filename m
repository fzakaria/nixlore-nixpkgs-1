From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python312Packages.topojson: init at 1.9
Date: Thu, 25 Jul 2024 15:29:41 +0000
Message-ID: <329928.patch.a9ac3a0eb5d3@nixpkgs.nixlore.dev>
In-Reply-To: <329928@nixpkgs.nixlore.dev>
References: <329928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329928/commits/a9ac3a0eb5d3ec94e9caf9ddabc56aec5d6d5275
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/topojson/default.nix       | 53 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 55 insertions(+)
 create mode 100644 pkgs/development/python-modules/topojson/default.nix

diff --git a/pkgs/development/python-modules/topojson/default.nix b/pkgs/development/python-modules/topojson/default.nix
new file mode 100644
index 000000000000..07ccde57cd23
--- /dev/null
+++ b/pkgs/development/python-modules/topojson/default.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  flit-core,
+  numpy,
+  shapely,
+  fiona,
+  geopandas,
+  geojson,
+  altair,
+  simplification,
+  ipywidgets,
+  pyshp,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "topojson";
+  version = "1.9";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "mattijn";
+    repo = "topojson";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-HhkO+YrfJ0qgCneJf4tLa7PjyFhSNg9HHi6eiz6b5UM=";
+  };
+
+  build-system = [ flit-core ];
+
+  dependencies = [
+    numpy
+    shapely
+    fiona
+    geopandas
+    geojson
+    altair
+    simplification
+    ipywidgets
+    pyshp
+  ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+  pythonImportsCheck = [ "topojson" ];
+
+  meta = {
+    description = "Encode spatial data as topology in Python";
+    homepage = "https://mattijn.github.io/topojson";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ sigmanificient ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7719008c587c..25bf9abb150c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16145,6 +16145,8 @@ self: super: with self; {
 
   toonapi = callPackage ../development/python-modules/toonapi { };
 
+  topojson =  callPackage ../development/python-modules/topojson { };
+
   toposort = callPackage ../development/python-modules/toposort { };
 
   toptica-lasersdk = callPackage ../development/python-modules/toptica-lasersdk { };
