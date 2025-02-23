From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.acme: update dependencies
Date: Sun, 23 Feb 2025 03:55:56 +0000
Message-ID: <384426.patch.16d2a43b3c56@nixpkgs.nixlore.dev>
In-Reply-To: <384426@nixpkgs.nixlore.dev>
References: <384426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384426/commits/16d2a43b3c56fb67114ceeb8333f53645073790f
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/acme/default.nix           | 27 ++++++++-----------
 1 file changed, 11 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/python-modules/acme/default.nix b/pkgs/development/python-modules/acme/default.nix
index 0b3ad8d27480..0e0a06cf031f 100644
--- a/pkgs/development/python-modules/acme/default.nix
+++ b/pkgs/development/python-modules/acme/default.nix
@@ -2,43 +2,38 @@
   buildPythonPackage,
   certbot,
   cryptography,
-  pyasn1,
   pyopenssl,
   pyrfc3339,
   josepy,
   pytz,
   requests,
-  requests-toolbelt,
-  six,
-  werkzeug,
-  ndg-httpsclient,
+  setuptools,
 }:
 
 buildPythonPackage rec {
-  inherit (certbot) src version;
-
   pname = "acme";
-  format = "setuptools";
+  inherit (certbot) version src;
+  pyproject = true;
+
+  sourceRoot = "${src.name}/acme";
+
+  build-system = [
+    setuptools
+  ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     cryptography
-    pyasn1
     pyopenssl
     pyrfc3339
     pytz
     requests
-    requests-toolbelt
-    six
-    werkzeug
-    ndg-httpsclient
     josepy
   ];
 
   # does not contain any tests
   doCheck = false;
-  pythonImportsCheck = [ "acme" ];
 
-  sourceRoot = "${src.name}/${pname}";
+  pythonImportsCheck = [ "acme" ];
 
   meta = certbot.meta // {
     description = "ACME protocol implementation in Python";
