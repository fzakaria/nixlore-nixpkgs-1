From: "Pavol Rusnak" <pavol@rusnak.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.trezor: 0.13.9 -> 0.13.10
Date: Wed, 12 Feb 2025 15:15:45 +0000
Message-ID: <381481.patch.ec2d600c1762@nixpkgs.nixlore.dev>
In-Reply-To: <381481@nixpkgs.nixlore.dev>
References: <381481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381481/commits/ec2d600c176209b5c59f07286ccdcf749581a18e
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/trezor/default.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/trezor/default.nix b/pkgs/development/python-modules/trezor/default.nix
index 62c94ce4bd7c..2b3147874c59 100644
--- a/pkgs/development/python-modules/trezor/default.nix
+++ b/pkgs/development/python-modules/trezor/default.nix
@@ -6,11 +6,14 @@
   click,
   construct,
   construct-classes,
+  cryptography,
   ecdsa,
   libusb1,
   mnemonic,
   requests,
   setuptools,
+  shamir-mnemonic,
+  slip10,
   typing-extensions,
   trezor-udev-rules,
   pytestCheckHook,
@@ -18,12 +21,12 @@
 
 buildPythonPackage rec {
   pname = "trezor";
-  version = "0.13.9";
+  version = "0.13.10";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-lFC9e7nSPl4zo8nljhjwWLRMnZw0ymZLSYGnlaqfse8=";
+    hash = "sha256-egtq5GKN0MMaXOtRJYkY2bvdOthROIg3IlgmsijuUE8=";
   };
 
   build-system = [ setuptools ];
@@ -32,10 +35,13 @@ buildPythonPackage rec {
     click
     construct
     construct-classes
+    cryptography
     ecdsa
     libusb1
     mnemonic
     requests
+    shamir-mnemonic
+    slip10
     typing-extensions
   ] ++ lib.optionals stdenv.hostPlatform.isLinux [ trezor-udev-rules ];
 
