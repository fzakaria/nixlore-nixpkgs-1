From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python312Packages.anytree: 2.12.1 -> 2.13.0
Date: Tue, 29 Apr 2025 07:55:05 +0000
Message-ID: <402760.patch.d98677027dc0@nixpkgs.nixlore.dev>
In-Reply-To: <402760@nixpkgs.nixlore.dev>
References: <402760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402760/commits/d98677027dc02b6b1794a97887e8f118d3339686
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/c0fec0de/anytree/compare/refs/tags/2.12.1...refs/tags/2.13.0

Changelog: https://github.com/c0fec0de/anytree/releases/tag/2.13.0
---
 .../python-modules/anytree/default.nix        | 59 +++++++++----------
 .../python-modules/anytree/graphviz.patch     | 13 ----
 2 files changed, 28 insertions(+), 44 deletions(-)
 delete mode 100644 pkgs/development/python-modules/anytree/graphviz.patch

diff --git a/pkgs/development/python-modules/anytree/default.nix b/pkgs/development/python-modules/anytree/default.nix
index 9483bf12dadc..a4b7b9254de3 100644
--- a/pkgs/development/python-modules/anytree/default.nix
+++ b/pkgs/development/python-modules/anytree/default.nix
@@ -2,62 +2,59 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  fontconfig,
   graphviz,
-  poetry-core,
-  pytest7CheckHook,
-  pythonOlder,
-  six,
-  replaceVars,
-  withGraphviz ? true,
+
+  # build-system
+  pdm-backend,
+
+  # tests
+  pytest-cov-stub,
+  pytestCheckHook,
+  pyyaml,
+  test2ref,
+  fontconfig,
 }:
 
 buildPythonPackage rec {
   pname = "anytree";
-  version = "2.12.1";
-  format = "pyproject";
-
-  disabled = pythonOlder "3.7";
+  version = "2.13.0";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "c0fec0de";
     repo = "anytree";
     tag = version;
-    hash = "sha256-5HU8kR3B2RHiGBraQ2FTgVtGHJi+Lha9U/7rpNsYCCI=";
+    hash = "sha256-kFNYJMWagpqixs84+AaNkh/28asLBJhibTP8LEEe4XY=";
   };
 
-  patches = lib.optionals withGraphviz [
-    (replaceVars ./graphviz.patch {
-      inherit graphviz;
-    })
-  ];
-
   postPatch = ''
-    # drop [project.urls] section, poetry-core 2.0 compat issue
-    sed -i "/project\.urls/,+4d" pyproject.toml
+    substituteInPlace src/anytree/exporter/dotexporter.py \
+      --replace-fail \
+        'cmd = ["dot"' \
+        'cmd = ["${lib.getExe' graphviz "dot"}"'
   '';
 
-  nativeBuildInputs = [ poetry-core ];
-
-  propagatedBuildInputs = [ six ];
+  build-system = [ pdm-backend ];
 
-  nativeCheckInputs = [ pytest7CheckHook ];
+  nativeCheckInputs = [
+    pytest-cov-stub
+    pytestCheckHook
+    pyyaml
+    test2ref
+  ];
 
   # Tests print “Fontconfig error: Cannot load default config file”
-  preCheck = lib.optionalString withGraphviz ''
+  preCheck = ''
     export FONTCONFIG_FILE=${fontconfig.out}/etc/fonts/fonts.conf
   '';
 
-  # Circular dependency anytree → graphviz → pango → glib → gtk-doc → anytree
-  doCheck = withGraphviz;
-
   pythonImportsCheck = [ "anytree" ];
 
-  meta = with lib; {
+  meta = {
     description = "Powerful and Lightweight Python Tree Data Structure";
     homepage = "https://github.com/c0fec0de/anytree";
     changelog = "https://github.com/c0fec0de/anytree/releases/tag/${version}";
-    license = licenses.asl20;
-    maintainers = with maitnainers; [ ];
+    license = lib.licenses.asl20;
+    maintainers = with lib.maitnainers; [ ];
   };
 }
diff --git a/pkgs/development/python-modules/anytree/graphviz.patch b/pkgs/development/python-modules/anytree/graphviz.patch
deleted file mode 100644
index 583b60444e35..000000000000
--- a/pkgs/development/python-modules/anytree/graphviz.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/anytree/exporter/dotexporter.py b/anytree/exporter/dotexporter.py
-index 9c10a68..209a952 100644
---- a/anytree/exporter/dotexporter.py
-+++ b/anytree/exporter/dotexporter.py
-@@ -228,7 +228,7 @@ class DotExporter(object):
-             for line in self:
-                 dotfile.write(("%s\n" % line).encode("utf-8"))
-             dotfile.flush()
--            cmd = ["dot", dotfilename, "-T", fileformat, "-o", filename]
-+            cmd = ["@graphviz@/bin/dot", dotfilename, "-T", fileformat, "-o", filename]
-             check_call(cmd)
-         try:
-             remove(dotfilename)
