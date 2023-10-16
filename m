From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.et-xmlfile: rename from et_xmlfile
Date: Mon, 16 Oct 2023 05:50:01 +0000
Message-ID: <261328.patch.ce69efdab386@nixpkgs.nixlore.dev>
In-Reply-To: <261328@nixpkgs.nixlore.dev>
References: <261328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261328/commits/ce69efdab386175f8c2277fb2f8c4e961725e574
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/et-xmlfile/default.nix     | 47 +++++++++++++++++++
 .../python-modules/et_xmlfile/default.nix     | 47 -------------------
 .../python-modules/openpyxl/default.nix       |  4 +-
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 +-
 5 files changed, 51 insertions(+), 50 deletions(-)
 create mode 100644 pkgs/development/python-modules/et-xmlfile/default.nix
 delete mode 100644 pkgs/development/python-modules/et_xmlfile/default.nix

diff --git a/pkgs/development/python-modules/et-xmlfile/default.nix b/pkgs/development/python-modules/et-xmlfile/default.nix
new file mode 100644
index 000000000000..b744d2a693dd
--- /dev/null
+++ b/pkgs/development/python-modules/et-xmlfile/default.nix
@@ -0,0 +1,47 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitLab
+, lxml
+, pytestCheckHook
+, pythonOlder
+}:
+
+buildPythonPackage rec {
+  pname = "et-xmlfile";
+  version = "1.1";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
+
+  src = fetchFromGitLab {
+    domain = "foss.heptapod.net";
+    owner = "openpyxl";
+    repo = "et_xmlfile";
+    rev = version;
+    hash = "sha256-MJimcnYKujOL3FedGreNpuw1Jpg48ataDmFd1qwTS5A=";
+  };
+
+  nativeCheckInputs = [
+    lxml
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [
+    "et_xmlfile"
+  ];
+
+  meta = with lib; {
+    description = "An implementation of lxml.xmlfile for the standard library";
+    longDescription = ''
+      et_xmlfile is a low memory library for creating large XML files.
+
+      It is based upon the xmlfile module from lxml with the aim of
+      allowing code to be developed that will work with both
+      libraries. It was developed initially for the openpyxl project
+      but is now a standalone module.
+    '';
+    homepage = "https://foss.heptapod.net/openpyxl/et_xmlfile";
+    license = licenses.mit;
+    maintainers = with maintainers; [ ];
+  };
+}
diff --git a/pkgs/development/python-modules/et_xmlfile/default.nix b/pkgs/development/python-modules/et_xmlfile/default.nix
deleted file mode 100644
index b744d2a693dd..000000000000
--- a/pkgs/development/python-modules/et_xmlfile/default.nix
+++ /dev/null
@@ -1,47 +0,0 @@
-{ lib
-, buildPythonPackage
-, fetchFromGitLab
-, lxml
-, pytestCheckHook
-, pythonOlder
-}:
-
-buildPythonPackage rec {
-  pname = "et-xmlfile";
-  version = "1.1";
-  format = "setuptools";
-
-  disabled = pythonOlder "3.7";
-
-  src = fetchFromGitLab {
-    domain = "foss.heptapod.net";
-    owner = "openpyxl";
-    repo = "et_xmlfile";
-    rev = version;
-    hash = "sha256-MJimcnYKujOL3FedGreNpuw1Jpg48ataDmFd1qwTS5A=";
-  };
-
-  nativeCheckInputs = [
-    lxml
-    pytestCheckHook
-  ];
-
-  pythonImportsCheck = [
-    "et_xmlfile"
-  ];
-
-  meta = with lib; {
-    description = "An implementation of lxml.xmlfile for the standard library";
-    longDescription = ''
-      et_xmlfile is a low memory library for creating large XML files.
-
-      It is based upon the xmlfile module from lxml with the aim of
-      allowing code to be developed that will work with both
-      libraries. It was developed initially for the openpyxl project
-      but is now a standalone module.
-    '';
-    homepage = "https://foss.heptapod.net/openpyxl/et_xmlfile";
-    license = licenses.mit;
-    maintainers = with maintainers; [ ];
-  };
-}
diff --git a/pkgs/development/python-modules/openpyxl/default.nix b/pkgs/development/python-modules/openpyxl/default.nix
index 03a33ef26a6b..799c991e40fe 100644
--- a/pkgs/development/python-modules/openpyxl/default.nix
+++ b/pkgs/development/python-modules/openpyxl/default.nix
@@ -1,6 +1,6 @@
 { lib
 , buildPythonPackage
-, et_xmlfile
+, et-xmlfile
 , fetchFromGitLab
 , jdcal
 , lxml
@@ -26,7 +26,7 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [
     jdcal
-    et_xmlfile
+    et-xmlfile
     lxml
   ];
 
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 94eeeb99eb80..301cc696d1f9 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -128,6 +128,7 @@ mapAliases ({
   eebrightbox = throw "eebrightbox is unmaintained upstream and has therefore been removed"; # added 2022-02-03
   EasyProcess = easyprocess; # added 2023-02-19
   email_validator = email-validator; # added 2022-06-22
+  et_xmlfile = et-xmlfile; # added 2023-10-16
   ev3dev2 = python-ev3dev2; # added 2023-06-19
   Fabric = fabric; # addedd 2023-02-19
   face_recognition = face-recognition; # added 2022-10-15
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a335505450ef..3ae9382d5338 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3611,7 +3611,7 @@ self: super: with self; {
 
   etuples = callPackage ../development/python-modules/etuples { };
 
-  et_xmlfile = callPackage ../development/python-modules/et_xmlfile { };
+  et-xmlfile = callPackage ../development/python-modules/et-xmlfile { };
 
   eufylife-ble-client = callPackage ../development/python-modules/eufylife-ble-client { };
 
