From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.flask-security: 5.6.1 -> 5.6.2
Date: Fri, 16 May 2025 03:40:38 +0000
Message-ID: <407518.patch.1c3439d19ae0@nixpkgs.nixlore.dev>
In-Reply-To: <407518@nixpkgs.nixlore.dev>
References: <407518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407518/commits/1c3439d19ae0e6753f11b5929d768faa050728c4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pallets-eco/flask-security/compare/refs/tags/5.6.1...refs/tags/5.6.2

Changelog: https://github.com/pallets-eco/flask-security/blob/5.6.2/CHANGES.rst
---
 .../python-modules/flask-security/default.nix            | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/flask-security/default.nix b/pkgs/development/python-modules/flask-security/default.nix
index 4564b9833f28..e2ef928937dc 100644
--- a/pkgs/development/python-modules/flask-security/default.nix
+++ b/pkgs/development/python-modules/flask-security/default.nix
@@ -32,6 +32,7 @@
   flask-login,
   flask-principal,
   flask-wtf,
+  libpass,
   markupsafe,
   passlib,
   importlib-resources,
@@ -52,7 +53,7 @@
 
 buildPythonPackage rec {
   pname = "flask-security";
-  version = "5.6.1";
+  version = "5.6.2";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
@@ -61,7 +62,7 @@ buildPythonPackage rec {
     owner = "pallets-eco";
     repo = "flask-security";
     tag = version;
-    hash = "sha256-sAO8wQd/YgPbi5+nQmkmmcTg7DJPYdUoT/EOMUpzr/M=";
+    hash = "sha256-mEl98Yp4USKu+z636yAb5p5qPBzcdQraZ/XaPbDoGWU=";
   };
 
   build-system = [ flit-core ];
@@ -73,7 +74,7 @@ buildPythonPackage rec {
     flask-principal
     flask-wtf
     markupsafe
-    passlib
+    (if pythonOlder "3.12" then passlib else libpass)
     importlib-resources
     wtforms
   ];
@@ -132,7 +133,7 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "flask_security" ];
 
   meta = with lib; {
-    changelog = "https://github.com/pallets-eco/flask-security/blob/${version}/CHANGES.rst";
+    changelog = "https://github.com/pallets-eco/flask-security/blob/${src.tag}/CHANGES.rst";
     homepage = "https://github.com/pallets-eco/flask-security";
     description = "Quickly add security features to your Flask application";
     license = licenses.mit;
