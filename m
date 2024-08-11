From: "DontEatOreo" <57304299+DontEatOreo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] customtkinter: build from source
Date: Sun, 11 Aug 2024 14:13:02 +0000
Message-ID: <333916.patch.36ea25b00708@nixpkgs.nixlore.dev>
In-Reply-To: <333916@nixpkgs.nixlore.dev>
References: <333916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333916/commits/36ea25b0070871b978fa0358f36e5e3af646485f
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c9490230ad2a36d7f4b7c4a8872f5bb92399eba1)
---
 .../0001-Add-Missing-Cfg-Packages.patch       | 15 ++++++++++
 .../python-modules/customtkinter/default.nix  | 29 ++++++++++++-------
 2 files changed, 33 insertions(+), 11 deletions(-)
 create mode 100644 pkgs/development/python-modules/customtkinter/0001-Add-Missing-Cfg-Packages.patch

diff --git a/pkgs/development/python-modules/customtkinter/0001-Add-Missing-Cfg-Packages.patch b/pkgs/development/python-modules/customtkinter/0001-Add-Missing-Cfg-Packages.patch
new file mode 100644
index 000000000000..29ff126b7ae4
--- /dev/null
+++ b/pkgs/development/python-modules/customtkinter/0001-Add-Missing-Cfg-Packages.patch
@@ -0,0 +1,15 @@
+diff --git a/setup.cfg b/setup.cfg
+index 5f95b7f..9250e4f 100644
+--- a/setup.cfg
++++ b/setup.cfg
+@@ -22,6 +22,10 @@ repository = https://github.com/tomschimansky/customtkinter
+ python_requires = >=3.7
+ packages =
+     customtkinter
++    customtkinter.assets.fonts
++    customtkinter.assets.fonts.Roboto
++    customtkinter.assets.icons
++    customtkinter.assets.themes
+     customtkinter.windows
+     customtkinter.windows.widgets
+     customtkinter.windows.widgets.appearance_mode
diff --git a/pkgs/development/python-modules/customtkinter/default.nix b/pkgs/development/python-modules/customtkinter/default.nix
index 2aa4364816b7..87b635bd95c6 100644
--- a/pkgs/development/python-modules/customtkinter/default.nix
+++ b/pkgs/development/python-modules/customtkinter/default.nix
@@ -2,11 +2,12 @@
   lib,
   buildPythonPackage,
   pythonOlder,
-  fetchPypi,
+  fetchFromGitHub,
   setuptools,
-  wheel,
   tkinter,
   darkdetect,
+  packaging,
+  typing-extensions,
 }:
 let
   pname = "customtkinter";
@@ -17,20 +18,26 @@ buildPythonPackage {
   pyproject = true;
   disabled = pythonOlder "3.7";
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-/Y2zuvqWHJgu5gMNuoC0wuJYWGMHVrUTmG2xkRPY0gc=";
+  src = fetchFromGitHub {
+    owner = "TomSchimansky";
+    repo = "CustomTkinter";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-1g2wdXbUv5xNnpflFLXvU39s16kmwvuegKWd91E3qm4=";
   };
 
-  nativeBuildInputs = [
+  build-system = [
     setuptools
-    wheel
+    tkinter
   ];
-  buildInputs = [ tkinter ];
-  propagatedBuildInputs = [ darkdetect ];
 
-  # No tests
-  doCheck = false;
+  dependencies = [
+    darkdetect
+    packaging
+    typing-extensions
+  ];
+
+  patches = [ ./0001-Add-Missing-Cfg-Packages.patch ];
+
   pythonImportsCheck = [ "customtkinter" ];
 
   meta = {
