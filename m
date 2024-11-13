From: "Pyrox" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/12] python312Packages.s2clientprotocol: 3.19.1.58600.0 -> 5.0.12.92440.3
Date: Wed, 13 Nov 2024 00:59:57 +0000
Message-ID: <355563.patch.5e49f054afbd@nixpkgs.nixlore.dev>
In-Reply-To: <355563@nixpkgs.nixlore.dev>
References: <355563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355563/commits/5e49f054afbdb3f4537dc0b5e634a60c0c4b17a4
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/s2clientprotocol/default.nix     | 10 ++++------
 .../s2clientprotocol/pure-version.patch             | 13 -------------
 2 files changed, 4 insertions(+), 19 deletions(-)
 delete mode 100644 pkgs/development/python-modules/s2clientprotocol/pure-version.patch

diff --git a/pkgs/development/python-modules/s2clientprotocol/default.nix b/pkgs/development/python-modules/s2clientprotocol/default.nix
index 08ce5f72eaaa..20a16053587a 100644
--- a/pkgs/development/python-modules/s2clientprotocol/default.nix
+++ b/pkgs/development/python-modules/s2clientprotocol/default.nix
@@ -7,16 +7,14 @@
 
 buildPythonPackage rec {
   pname = "s2clientprotocol";
-  version = "3.19.1.58600.0";
-  format = "setuptools";
+  version = "5.0.13.92440.3";
+  format = "wheel";
 
   src = fetchPypi {
-    inherit pname version;
-    sha256 = "02jqwdfj5zpag4c5nf0707qmwk7sqm98yfgrd19rq6pi58zgl74f";
+    inherit pname version format;
+    hash = "sha256-56VjdECnEIrBG1m1oA7F2rbDGH7mucBR2LZpIRnYSnU=";
   };
 
-  patches = [ ./pure-version.patch ];
-
   buildInputs = [ protobuf ];
 
   meta = {
diff --git a/pkgs/development/python-modules/s2clientprotocol/pure-version.patch b/pkgs/development/python-modules/s2clientprotocol/pure-version.patch
deleted file mode 100644
index 43675c3bb11c..000000000000
--- a/pkgs/development/python-modules/s2clientprotocol/pure-version.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/setup.py b/setup.py
-index 89131a8..19527df 100755
---- a/setup.py
-+++ b/setup.py
-@@ -13,8 +13,6 @@ from distutils.spawn import find_executable
- from setuptools import setup
- from setuptools.command.build_py import build_py
- 
--import gameversion_autogen as ver
--
- SETUP_DIR = os.path.dirname(os.path.abspath(__file__))
- PROTO_DIR = os.path.join(SETUP_DIR, 's2clientprotocol')
- 
