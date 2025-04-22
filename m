From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] linien-gui: fix build
Date: Tue, 22 Apr 2025 10:30:35 +0000
Message-ID: <400799.patch.1774663088df@nixpkgs.nixlore.dev>
In-Reply-To: <400799@nixpkgs.nixlore.dev>
References: <400799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400799/commits/1774663088dfa6f5fb9334cc2fd170677d05d859
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/linien-gui/package.nix        | 22 +++++++++++++++----
 .../python-modules/linien-common/default.nix  | 18 ++++++++-------
 2 files changed, 28 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/li/linien-gui/package.nix b/pkgs/by-name/li/linien-gui/package.nix
index 62461c26af03..213c4174db1c 100644
--- a/pkgs/by-name/li/linien-gui/package.nix
+++ b/pkgs/by-name/li/linien-gui/package.nix
@@ -4,15 +4,23 @@
   qt5,
 }:
 
-python3.pkgs.buildPythonApplication rec {
+let
+  python = python3.override {
+    self = python;
+    packageOverrides = self: super: {
+      numpy = super.numpy_1;
+    };
+  };
+in
+python.pkgs.buildPythonApplication rec {
   pname = "linien-gui";
   pyproject = true;
 
-  inherit (python3.pkgs.linien-common) src version;
+  inherit (python.pkgs.linien-common) src version;
 
   sourceRoot = "${src.name}/linien-gui";
 
-  build-system = with python3.pkgs; [
+  build-system = with python.pkgs; [
     setuptools
   ];
   nativeBuildInputs = [
@@ -25,7 +33,7 @@ python3.pkgs.buildPythonApplication rec {
     qt5.qtwayland
   ];
 
-  dependencies = with python3.pkgs; [
+  dependencies = with python.pkgs; [
     appdirs
     click
     pyqtgraph
@@ -41,6 +49,12 @@ python3.pkgs.buildPythonApplication rec {
     makeWrapperArgs+=("''${qtWrapperArgs[@]}")
   '';
 
+  passthru = {
+    # Useful for creating .withPackages environments, see NOTE near
+    # `python3Packages.linien-common.meta.broken`.
+    inherit python;
+  };
+
   meta = {
     description = "Graphical user interface of the Linien spectroscopy lock application";
     mainProgram = "linien";
diff --git a/pkgs/development/python-modules/linien-common/default.nix b/pkgs/development/python-modules/linien-common/default.nix
index 9b0d79059222..04b0a1c1d665 100644
--- a/pkgs/development/python-modules/linien-common/default.nix
+++ b/pkgs/development/python-modules/linien-common/default.nix
@@ -70,19 +70,21 @@ buildPythonPackage rec {
     #
     # To evaluate this package with python3.withPackages, use:
     #
-    # pythonEnv = python3.override {
-    #   packageOverrides = self: super: {
-    #     numpy = super.numpy_1;
-    #   };
-    # }.withPackages(ps: {
+    # pythonEnv = pkgs.linien-gui.passthru.python.withPackages(ps: {
     #   ps.linien-common
     #   # Other packages...
     # });
     #
     # NOTE that the above Python environment will use Numpy 1 throughout all
-    # packages wrapped there, and this may trigger rebuilds for dependencies
-    # that depend on Numpy too. Be ready to also add more `packageOverrides` to
-    # make sure these other dependencies do build with numpy_1.
+    # packages wrapped there (see expression in linien-gui), and this may
+    # trigger rebuilds for dependencies that depend on Numpy too. Be ready to
+    # also add more `packageOverrides` to make sure these other dependencies do
+    # build with numpy_1.
+    #
+    # Last NOTE: If you need more packageOverrides besides those provided in
+    # the `linien-gui` expression, beware of:
+    #
+    # - https://github.com/NixOS/nixpkgs/issues/44426
     broken = lib.versionAtLeast numpy.version "2";
   };
 }
