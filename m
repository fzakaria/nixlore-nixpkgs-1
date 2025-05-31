From: "ifurther" <55025025+ifurther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] python3Packages.glue-qt: init at 0.3.3
Date: Sat, 31 May 2025 18:26:04 +0000
Message-ID: <412734.patch.7a38d8837f0e@nixpkgs.nixlore.dev>
In-Reply-To: <412734@nixpkgs.nixlore.dev>
References: <412734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412734/commits/7a38d8837f0eeddca4065ff406b2143e4fc2392d
X-GitHub-Login: ifurther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/glue-qt/default.nix        | 105 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +
 2 files changed, 107 insertions(+)
 create mode 100644 pkgs/development/python-modules/glue-qt/default.nix

diff --git a/pkgs/development/python-modules/glue-qt/default.nix b/pkgs/development/python-modules/glue-qt/default.nix
new file mode 100644
index 000000000000..010a9e840092
--- /dev/null
+++ b/pkgs/development/python-modules/glue-qt/default.nix
@@ -0,0 +1,105 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pythonOlder,
+  astropy,
+  copyDesktopItems,
+  makeDesktopItem,
+  echo,
+  glue-core,
+  ipython,
+  ipykernel,
+  matplotlib,
+  numpy,
+  pyqt-builder,
+  pytestCheckHook,
+  pytest-cov,
+  pvextractor,
+  qtconsole,
+  scipy,
+  setuptools,
+  setuptools-scm,
+}:
+
+buildPythonPackage rec {
+  pname = "glue-qt";
+  version = "0.3.3";
+  pyproject = true;
+
+  disabled = pythonOlder "3.8";
+
+  src = fetchFromGitHub {
+    owner = "glue-viz";
+    repo = "glue-qt";
+    tag = "v${version}";
+    hash = "sha256-Er/fvE7YKtJfahGt9TRFjY3TqURy+XLoOuXLf7/uH5M=";
+  };
+
+  buildInputs = [ pyqt-builder ];
+
+  nativeBuildInputs = [ copyDesktopItems ];
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  dependencies = [
+    astropy
+    glue-core
+    echo
+    ipython
+    ipykernel
+    matplotlib
+    numpy
+    pvextractor
+    setuptools
+    scipy
+    qtconsole
+  ];
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "Glueviz";
+      categories = [
+        "Education"
+        "Science"
+      ];
+      exec = "glue";
+      icon = "glueviz";
+      comment = meta.description;
+      desktopName = "Glueviz";
+    })
+  ];
+
+  postInstall = ''
+    install -Dm644 $src/glueviz.png $out/share/pixmaps/glueviz.png
+  '';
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
+  pythonImportsCheck = [ "glue_qt" ];
+
+  dontWrapQtApps = true;
+
+  preFixup = ''
+    makeWrapperArgs+=("''${qtWrapperArgs[@]}")
+  '';
+
+  meta = with lib; {
+    homepage = "https://glueviz.org";
+    description = "Multidimensional data visualization across files";
+    license = licenses.bsd3; # https://github.com/glue-viz/glue-qt/blob/main/LICENSE
+    maintainers = with maintainers; [ ifurther ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3f7fc7566b7e..4458746b208a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5724,6 +5724,8 @@ self: super: with self; {
 
   glue-core = callPackage ../development/python-modules/glue-core { };
 
+  glue-qt = callPackage ../development/python-modules/glue-qt { };
+
   gluonts = callPackage ../development/python-modules/gluonts { };
 
   glymur = callPackage ../development/python-modules/glymur { };
