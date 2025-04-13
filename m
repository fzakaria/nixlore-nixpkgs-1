From: "Sam Willcocks" <sam@wlcx.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pyqt-distutils: init at 0.7.3
Date: Sun, 13 Apr 2025 15:51:22 +0000
Message-ID: <398395.patch.7283e23f7c25@nixpkgs.nixlore.dev>
In-Reply-To: <398395@nixpkgs.nixlore.dev>
References: <398395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398395/commits/7283e23f7c255b5d166b0f1db68adcc8aac6eedd
X-GitHub-Login: wlcx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyqt-distutils/default.nix | 22 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 24 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyqt-distutils/default.nix

diff --git a/pkgs/development/python-modules/pyqt-distutils/default.nix b/pkgs/development/python-modules/pyqt-distutils/default.nix
new file mode 100644
index 000000000000..d4b8bac904c2
--- /dev/null
+++ b/pkgs/development/python-modules/pyqt-distutils/default.nix
@@ -0,0 +1,22 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+}:
+let
+  pname = "pyqt-distutils";
+  version = "0.7.3";
+in
+buildPythonPackage {
+  inherit pname version;
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-7luMMNOwpHOlwj5DsqKc6OR/p7SNjckYFpU9o3vAU+g=";
+  };
+  meta = {
+    description = "Distutils extensions to work with PyQt applications and UI files";
+    homepage = "https://github.com/ColinDuquesnoy/pyqt_distutils";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.samw ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index da755bfe25b7..22a1ffc9a332 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12979,6 +12979,8 @@ self: super: with self; {
 
   pyqt-builder = callPackage ../development/python-modules/pyqt-builder { };
 
+  pyqt-distutils = callPackage ../development/python-modules/pyqt-distutils { };
+
   pyqt3d = pkgs.libsForQt5.callPackage ../development/python-modules/pyqt3d {
     inherit (self)
       buildPythonPackage
