From: "ifurther" <55025025+ifurther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] python3Packages.glue-vispy-viewers: init at 1.2.3
Date: Sat, 31 May 2025 18:26:05 +0000
Message-ID: <412734.patch.52635d15d570@nixpkgs.nixlore.dev>
In-Reply-To: <412734@nixpkgs.nixlore.dev>
References: <412734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412734/commits/52635d15d5707c3bd0e0f00b250eca42f3a0519e
X-GitHub-Login: ifurther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../glue-vispy-viewers/default.nix            | 78 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 80 insertions(+)
 create mode 100644 pkgs/development/python-modules/glue-vispy-viewers/default.nix

diff --git a/pkgs/development/python-modules/glue-vispy-viewers/default.nix b/pkgs/development/python-modules/glue-vispy-viewers/default.nix
new file mode 100644
index 000000000000..031ece3d72c1
--- /dev/null
+++ b/pkgs/development/python-modules/glue-vispy-viewers/default.nix
@@ -0,0 +1,78 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pythonOlder,
+  glue-core,
+  matplotlib,
+  numpy,
+  pytestCheckHook,
+  echo,
+  scipy,
+  glfw,
+  imageio,
+  vispy,
+  pyopengl,
+  pytest-cov,
+  setuptools,
+  setuptools-scm,
+}:
+
+buildPythonPackage rec {
+  pname = "glue-vispy-viewers";
+  version = "1.2.3";
+  pyproject = true;
+
+  disabled = pythonOlder "3.8";
+
+  src = fetchFromGitHub {
+    owner = "glue-viz";
+    repo = "glue-vispy-viewers";
+    tag = "v${version}";
+    hash = "sha256-rmfi0hyNhpI0mYCFX2AYboSGGbe70a9KBonlyMK6EIM=";
+  };
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  dependencies = [
+    glue-core
+    echo
+    matplotlib
+    glfw
+    imageio
+    vispy
+    numpy
+    setuptools
+    scipy
+    pyopengl
+  ];
+
+  dontConfigure = true;
+
+  # collecting ... qt.qpa.xcb: could not connect to display
+  # qt.qpa.plugin: Could not load the Qt platform plugin "xcb" in "" even though it was found.
+  doCheck = false;
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-cov
+  ];
+
+  pythonImportsCheck = [ "glue_vispy_viewers" ];
+
+  dontWrapQtApps = true;
+
+  preFixup = ''
+    makeWrapperArgs+=("''${qtWrapperArgs[@]}")
+  '';
+
+  meta = with lib; {
+    homepage = "https://glueviz.org";
+    description = "Vispy-based viewers for Glue";
+    license = licenses.bsd2; # https://github.com/glue-viz/glue-vispy-viewers/blob/main/LICENSE
+    maintainers = with maintainers; [ ifurther ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4458746b208a..05e29dc1580b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5726,6 +5726,8 @@ self: super: with self; {
 
   glue-qt = callPackage ../development/python-modules/glue-qt { };
 
+  glue-vispy-viewers = callPackage ../development/python-modules/glue-vispy-viewers { };
+
   gluonts = callPackage ../development/python-modules/gluonts { };
 
   glymur = callPackage ../development/python-modules/glymur { };
