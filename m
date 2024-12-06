From: "con-f-use" <con-f-use@gmx.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cot: unvendor versioneer
Date: Fri, 06 Dec 2024 00:48:30 +0000
Message-ID: <362256.patch.16897cd6dfb2@nixpkgs.nixlore.dev>
In-Reply-To: <362256@nixpkgs.nixlore.dev>
References: <362256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362256/commits/16897cd6dfb2a99652b913e5ec49ff50753b6206
X-GitHub-Login: con-f-use
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/cot/configparser312.patch     | 16 ----------------
 pkgs/development/python-modules/cot/default.nix  | 10 +++++++---
 2 files changed, 7 insertions(+), 19 deletions(-)
 delete mode 100644 pkgs/development/python-modules/cot/configparser312.patch

diff --git a/pkgs/development/python-modules/cot/configparser312.patch b/pkgs/development/python-modules/cot/configparser312.patch
deleted file mode 100644
index 3863b41cf185..000000000000
--- a/pkgs/development/python-modules/cot/configparser312.patch
+++ /dev/null
@@ -1,16 +0,0 @@
-diff --git a/versioneer.py b/versioneer.py
-index f250cde..2dddf8b 100644
---- a/versioneer.py
-+++ b/versioneer.py
-@@ -339,9 +339,9 @@ def get_config_from_root(root):
-     # configparser.NoOptionError (if it lacks "VCS="). See the docstring at
-     # the top of versioneer.py for instructions on writing your setup.cfg .
-     setup_cfg = os.path.join(root, "setup.cfg")
--    parser = configparser.SafeConfigParser()
-+    parser = configparser.ConfigParser()
-     with open(setup_cfg, "r") as f:
--        parser.readfp(f)
-+        parser.read_file(f)
-     VCS = parser.get("versioneer", "VCS")  # mandatory
- 
-     def get(parser, name):
diff --git a/pkgs/development/python-modules/cot/default.nix b/pkgs/development/python-modules/cot/default.nix
index 02a0dc5cd5a6..5f28ef159c4d 100644
--- a/pkgs/development/python-modules/cot/default.nix
+++ b/pkgs/development/python-modules/cot/default.nix
@@ -7,7 +7,6 @@
   pyopenssl,
   pytest-mock,
   pytestCheckHook,
-  pythonAtLeast,
   pyvmomi,
   qemu,
   requests,
@@ -15,6 +14,7 @@
   setuptools,
   stdenv,
   verboselogs,
+  versioneer,
 }:
 
 buildPythonPackage rec {
@@ -27,6 +27,11 @@ buildPythonPackage rec {
     hash = "sha256-9LNVNBX5DarGVvidPoLnmz11F5Mjm7FzpoO0zAzrJjU=";
   };
 
+  build-system = [
+    setuptools
+    versioneer
+  ];
+
   propagatedBuildInputs = [
     colorlog
     distutils
@@ -44,12 +49,11 @@ buildPythonPackage rec {
     qemu
   ];
 
-  patches = [ ./configparser312.patch ];
-
   prePatch = ''
     # argparse is part of the standardlib
     substituteInPlace setup.py \
       --replace "'argparse'," ""
+    rm versioneer.py
   '';
 
   disabledTests = [
