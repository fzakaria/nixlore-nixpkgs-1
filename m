From: "con-f-use" <con-f-use@gmx.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cot: fixes for python312
Date: Fri, 06 Dec 2024 00:48:29 +0000
Message-ID: <362256.patch.2f06449e64f4@nixpkgs.nixlore.dev>
In-Reply-To: <362256@nixpkgs.nixlore.dev>
References: <362256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362256/commits/2f06449e64f464887f79c457511859d41861ea82
X-GitHub-Login: con-f-use
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/cot/configparser312.patch     | 16 ++++++++++++++++
 pkgs/development/python-modules/cot/default.nix  |  5 ++++-
 2 files changed, 20 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/python-modules/cot/configparser312.patch

diff --git a/pkgs/development/python-modules/cot/configparser312.patch b/pkgs/development/python-modules/cot/configparser312.patch
new file mode 100644
index 000000000000..3863b41cf185
--- /dev/null
+++ b/pkgs/development/python-modules/cot/configparser312.patch
@@ -0,0 +1,16 @@
+diff --git a/versioneer.py b/versioneer.py
+index f250cde..2dddf8b 100644
+--- a/versioneer.py
++++ b/versioneer.py
+@@ -339,9 +339,9 @@ def get_config_from_root(root):
+     # configparser.NoOptionError (if it lacks "VCS="). See the docstring at
+     # the top of versioneer.py for instructions on writing your setup.cfg .
+     setup_cfg = os.path.join(root, "setup.cfg")
+-    parser = configparser.SafeConfigParser()
++    parser = configparser.ConfigParser()
+     with open(setup_cfg, "r") as f:
+-        parser.readfp(f)
++        parser.read_file(f)
+     VCS = parser.get("versioneer", "VCS")  # mandatory
+ 
+     def get(parser, name):
diff --git a/pkgs/development/python-modules/cot/default.nix b/pkgs/development/python-modules/cot/default.nix
index fb3a138627ad..02a0dc5cd5a6 100644
--- a/pkgs/development/python-modules/cot/default.nix
+++ b/pkgs/development/python-modules/cot/default.nix
@@ -11,6 +11,7 @@
   pyvmomi,
   qemu,
   requests,
+  distutils,
   setuptools,
   stdenv,
   verboselogs,
@@ -28,6 +29,7 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [
     colorlog
+    distutils
     pyvmomi
     requests
     verboselogs
@@ -42,6 +44,8 @@ buildPythonPackage rec {
     qemu
   ];
 
+  patches = [ ./configparser312.patch ];
+
   prePatch = ''
     # argparse is part of the standardlib
     substituteInPlace setup.py \
@@ -84,6 +88,5 @@ buildPythonPackage rec {
     '';
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ evanjs ];
-    broken = pythonAtLeast "3.12"; # Because it requires packages removed from 3.12 onwards
   };
 }
