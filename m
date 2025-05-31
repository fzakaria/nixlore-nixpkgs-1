From: "ifurther" <55025025+ifurther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] python3Packages.glueviz: init at 1.4.0
Date: Sat, 31 May 2025 18:26:06 +0000
Message-ID: <412734.patch.ccc200192606@nixpkgs.nixlore.dev>
In-Reply-To: <412734@nixpkgs.nixlore.dev>
References: <412734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412734/commits/ccc20019260697ac39f01b5b73f4484cbf385c86
X-GitHub-Login: ifurther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/glueviz/default.nix        | 51 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 53 insertions(+)
 create mode 100644 pkgs/development/python-modules/glueviz/default.nix

diff --git a/pkgs/development/python-modules/glueviz/default.nix b/pkgs/development/python-modules/glueviz/default.nix
new file mode 100644
index 000000000000..4aded521ba60
--- /dev/null
+++ b/pkgs/development/python-modules/glueviz/default.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  python,
+}:
+buildPythonPackage rec {
+  pname = "glueviz";
+  version = "1.4.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "glue-viz";
+    repo = "glueviz";
+    tag = "v${version}";
+    hash = "sha256-R2yzeq/+VV7TAl/kAwJyTI6o5PfdM5jBFR9IV48cqlU=";
+  };
+
+  build-system = with python.pkgs; [
+    setuptools
+    setuptools-scm
+  ];
+
+  dependencies = with python.pkgs; [
+    ipython
+    matplotlib
+    mpl-scatter-density
+    numpy
+    glue-core
+    glue-qt
+    glue-vispy-viewers
+  ];
+
+  dontConfigure = true;
+
+  # collecting ... qt.qpa.xcb: could not connect to display
+  # qt.qpa.plugin: Could not load the Qt platform plugin "xcb" in "" even though it was found.
+  doCheck = false;
+
+  dontWrapQtApps = true;
+
+  # it just a meta package
+  pythonImportsCheck = [ "glue" ];
+
+  meta = with lib; {
+    homepage = "https://glueviz.org";
+    description = "The glueviz meta-package";
+    license = licenses.bsd3; # https://github.com/glue-viz/glueviz/blob/main/LICENSE
+    maintainers = with maintainers; [ ifurther ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 05e29dc1580b..9bbda760ec6e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5728,6 +5728,8 @@ self: super: with self; {
 
   glue-vispy-viewers = callPackage ../development/python-modules/glue-vispy-viewers { };
 
+  glueviz = callPackage ../development/python-modules/glueviz { };
+
   gluonts = callPackage ../development/python-modules/gluonts { };
 
   glymur = callPackage ../development/python-modules/glymur { };
