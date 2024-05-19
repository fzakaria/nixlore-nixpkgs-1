From: "Donovan Glover" <donovan@dglover.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] icoextract: migrate to by-name
Date: Sun, 19 May 2024 14:28:45 +0000
Message-ID: <312909.patch.a4630ce47579@nixpkgs.nixlore.dev>
In-Reply-To: <312909@nixpkgs.nixlore.dev>
References: <312909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312909/commits/a4630ce4757923f269287da91f98f2932a128628
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

icoextract is primarily a command-line tool.

Also removes the no longer required pythonOlder check.
---
 .../ic/icoextract/exe-thumbnailer.thumbnailer |  3 ++
 pkgs/by-name/ic/icoextract/package.nix        | 45 ++++++++++++++++
 .../python-modules/icoextract/default.nix     | 51 -------------------
 .../icoextract/exe-thumbnailer.thumbnailer    |  3 --
 pkgs/top-level/python-packages.nix            |  4 +-
 5 files changed, 51 insertions(+), 55 deletions(-)
 create mode 100644 pkgs/by-name/ic/icoextract/exe-thumbnailer.thumbnailer
 create mode 100644 pkgs/by-name/ic/icoextract/package.nix
 delete mode 100644 pkgs/development/python-modules/icoextract/default.nix
 delete mode 100644 pkgs/development/python-modules/icoextract/exe-thumbnailer.thumbnailer

diff --git a/pkgs/by-name/ic/icoextract/exe-thumbnailer.thumbnailer b/pkgs/by-name/ic/icoextract/exe-thumbnailer.thumbnailer
new file mode 100644
index 000000000000..c275ac919b6b
--- /dev/null
+++ b/pkgs/by-name/ic/icoextract/exe-thumbnailer.thumbnailer
@@ -0,0 +1,3 @@
+[Thumbnailer Entry]
+Exec=@out@/bin/exe-thumbnailer -v -s %s %i %o
+MimeType=application/x-ms-dos-executable;application/x-dosexec;application/x-msdownload
diff --git a/pkgs/by-name/ic/icoextract/package.nix b/pkgs/by-name/ic/icoextract/package.nix
new file mode 100644
index 000000000000..d1f585338545
--- /dev/null
+++ b/pkgs/by-name/ic/icoextract/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  python3Packages,
+  fetchPypi,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "icoextract";
+  version = "0.1.5";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    extension = "tar.gz";
+    hash = "sha256-/UxnWNyRNtwI4Rxx97i5QyjeMrUr5Sq+TfLTmU0xWyc=";
+  };
+
+  build-system = with python3Packages; [ setuptools ];
+
+  dependencies = with python3Packages; [
+    pefile
+    pillow
+  ];
+
+  # tests expect mingw and multiarch
+  doCheck = false;
+
+  pythonImportsCheck = [ "icoextract" ];
+
+  postInstall = ''
+    mkdir -p $out/share/thumbnailers
+    substituteAll ${./exe-thumbnailer.thumbnailer} $out/share/thumbnailers/exe-thumbnailer.thumbnailer
+  '';
+
+  meta = with lib; {
+    description = "Extract icons from Windows PE files";
+    homepage = "https://github.com/jlu5/icoextract";
+    changelog = "https://github.com/jlu5/icoextract/blob/${version}/CHANGELOG.md";
+    license = licenses.mit;
+    maintainers = with maintainers; [
+      bryanasdev000
+      donovanglover
+    ];
+  };
+}
diff --git a/pkgs/development/python-modules/icoextract/default.nix b/pkgs/development/python-modules/icoextract/default.nix
deleted file mode 100644
index e9ef6393f22f..000000000000
--- a/pkgs/development/python-modules/icoextract/default.nix
+++ /dev/null
@@ -1,51 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchPypi,
-  pefile,
-  pillow,
-  pythonOlder,
-  setuptools,
-}:
-
-buildPythonPackage rec {
-  pname = "icoextract";
-  version = "0.1.5";
-  pyproject = true;
-
-  disabled = pythonOlder "3.8";
-
-  src = fetchPypi {
-    inherit pname version;
-    extension = "tar.gz";
-    hash = "sha256-/UxnWNyRNtwI4Rxx97i5QyjeMrUr5Sq+TfLTmU0xWyc=";
-  };
-
-  build-system = [ setuptools ];
-
-  dependencies = [
-    pefile
-    pillow
-  ];
-
-  # tests expect mingw and multiarch
-  doCheck = false;
-
-  pythonImportsCheck = [ "icoextract" ];
-
-  postInstall = ''
-    mkdir -p $out/share/thumbnailers
-    substituteAll ${./exe-thumbnailer.thumbnailer} $out/share/thumbnailers/exe-thumbnailer.thumbnailer
-  '';
-
-  meta = with lib; {
-    description = "Extract icons from Windows PE files";
-    homepage = "https://github.com/jlu5/icoextract";
-    changelog = "https://github.com/jlu5/icoextract/blob/${version}/CHANGELOG.md";
-    license = licenses.mit;
-    maintainers = with maintainers; [
-      bryanasdev000
-      donovanglover
-    ];
-  };
-}
diff --git a/pkgs/development/python-modules/icoextract/exe-thumbnailer.thumbnailer b/pkgs/development/python-modules/icoextract/exe-thumbnailer.thumbnailer
deleted file mode 100644
index c275ac919b6b..000000000000
--- a/pkgs/development/python-modules/icoextract/exe-thumbnailer.thumbnailer
+++ /dev/null
@@ -1,3 +0,0 @@
-[Thumbnailer Entry]
-Exec=@out@/bin/exe-thumbnailer -v -s %s %i %o
-MimeType=application/x-ms-dos-executable;application/x-dosexec;application/x-msdownload
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 983d0d25bb97..b5545719af50 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5755,7 +5755,9 @@ self: super: with self; {
 
   idasen = callPackage ../development/python-modules/idasen { };
 
-  icoextract = callPackage ../development/python-modules/icoextract { };
+  icoextract = toPythonModule (pkgs.icoextract.override {
+    python3Packages = self;
+  });
 
   icontract = callPackage ../development/python-modules/icontract { };
 
