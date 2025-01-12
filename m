From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.formencode: fix build
Date: Sun, 12 Jan 2025 11:59:54 +0000
Message-ID: <373164.patch.be81e03dd41f@nixpkgs.nixlore.dev>
In-Reply-To: <373164@nixpkgs.nixlore.dev>
References: <373164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373164/commits/be81e03dd41f23b5f0135aad93d416bcad2ad238
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/formencode/default.nix            | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/formencode/default.nix b/pkgs/development/python-modules/formencode/default.nix
index 216e48dd1ff2..09a803e2c7f3 100644
--- a/pkgs/development/python-modules/formencode/default.nix
+++ b/pkgs/development/python-modules/formencode/default.nix
@@ -6,6 +6,7 @@
   setuptools-scm,
   six,
   dnspython,
+  legacy-cgi,
   pycountry,
   pytestCheckHook,
 }:
@@ -27,9 +28,12 @@ buildPythonPackage rec {
     sed -i '/setuptools_scm_git_archive/d' setup.py
   '';
 
-  nativeBuildInputs = [ setuptools-scm ];
+  build-system = [ setuptools-scm ];
 
-  propagatedBuildInputs = [ six ];
+  dependencies = [
+    six
+    legacy-cgi
+  ];
 
   nativeCheckInputs = [
     dnspython
@@ -43,10 +47,10 @@ buildPythonPackage rec {
     "test_unicode_ascii_subgroup"
   ];
 
-  meta = with lib; {
+  meta = {
     description = "FormEncode validates and converts nested structures";
     homepage = "http://formencode.org";
-    license = licenses.mit;
+    license = lib.licenses.mit;
     maintainers = [ ];
   };
 }
