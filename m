From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.wsgidav: add inputs for cli usage
Date: Mon, 11 Nov 2024 10:42:02 +0000
Message-ID: <355175.patch.d24cfa145239@nixpkgs.nixlore.dev>
In-Reply-To: <355175@nixpkgs.nixlore.dev>
References: <355175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355175/commits/d24cfa145239b3f4ccaab853f2babb70e5148679
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #355155
---
 .../python-modules/wsgidav/default.nix            | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/wsgidav/default.nix b/pkgs/development/python-modules/wsgidav/default.nix
index c05415323093..5717b1779da7 100644
--- a/pkgs/development/python-modules/wsgidav/default.nix
+++ b/pkgs/development/python-modules/wsgidav/default.nix
@@ -2,13 +2,14 @@
   lib,
   buildPythonPackage,
   cheroot,
-  fetchFromGitHub,
-  pytestCheckHook,
-  pythonOlder,
   defusedxml,
+  fetchFromGitHub,
   jinja2,
   json5,
+  lxml,
+  pytestCheckHook,
   python-pam,
+  pythonOlder,
   pyyaml,
   requests,
   setuptools,
@@ -37,12 +38,16 @@ buildPythonPackage rec {
     defusedxml
     jinja2
     json5
-    python-pam
+    cheroot
+    lxml
     pyyaml
   ];
 
+  optional-dependencies = {
+    pam = [ python-pam ];
+  };
+
   nativeCheckInputs = [
-    cheroot
     pytestCheckHook
     requests
     webtest
