From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.python-ldap: fix build
Date: Thu, 11 Jul 2024 13:55:33 +0000
Message-ID: <326321.patch.9719ed90ec79@nixpkgs.nixlore.dev>
In-Reply-To: <326321@nixpkgs.nixlore.dev>
References: <326321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326321/commits/9719ed90ec799c5fd963b7a437a2ff2ed8686ca8
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/python-ldap/default.nix          | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-ldap/default.nix b/pkgs/development/python-modules/python-ldap/default.nix
index c54395cabe7d..d45fb2da2e0b 100644
--- a/pkgs/development/python-modules/python-ldap/default.nix
+++ b/pkgs/development/python-modules/python-ldap/default.nix
@@ -26,7 +26,7 @@ buildPythonPackage rec {
   version = "3.4.4";
   pyproject = true;
 
-  disabled = pythonOlder "3.6" || pythonAtLeast "3.12"; # requires distutils
+  disabled = pythonOlder "3.6";
 
   src = fetchFromGitHub {
     owner = "python-ldap";
@@ -35,7 +35,16 @@ buildPythonPackage rec {
     hash = "sha256-v1cWoRGxbvvFnHqnwoIfmiQQcxfaA8Bf3+M5bE5PtuU=";
   };
 
-  build-system = [ setuptools ];
+  build-system = [
+    (setuptools.overrideAttrs {
+      postPatch = ''
+        substituteInPlace setuptools/_distutils/util.py \
+          --replace-fail \
+            "from distutils.util import byte_compile" \
+            "from setuptools._distutils.util import byte_compile"
+      '';
+    })
+  ];
 
   buildInputs = [
     openldap
