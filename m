From: "Florian Brandes" <florian.brandes@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.flask-security-too: 5.4.1 -> 5.4.2
Date: Sun, 03 Mar 2024 08:40:23 +0000
Message-ID: <292973.patch.dd3329327d9f@nixpkgs.nixlore.dev>
In-Reply-To: <292973@nixpkgs.nixlore.dev>
References: <292973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292973/commits/dd3329327d9f3ef779cf1bf15cc8bcc02e0bd412
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Florian Brandes <florian.brandes@posteo.de>
---
 .../python-modules/flask-security-too/default.nix         | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/flask-security-too/default.nix b/pkgs/development/python-modules/flask-security-too/default.nix
index ba319022e584..e2058bddc2ad 100644
--- a/pkgs/development/python-modules/flask-security-too/default.nix
+++ b/pkgs/development/python-modules/flask-security-too/default.nix
@@ -33,7 +33,6 @@
 , passlib
 , importlib-resources
 , wtforms
-, freezegun
 
 # tests
 , argon2-cffi
@@ -43,11 +42,12 @@
 , pony
 , pytestCheckHook
 , zxcvbn
+, freezegun
 }:
 
 buildPythonPackage rec {
   pname = "flask-security-too";
-  version = "5.4.1";
+  version = "5.4.2";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -55,7 +55,7 @@ buildPythonPackage rec {
   src = fetchPypi {
     pname = "Flask-Security-Too";
     inherit version;
-    hash = "sha256-Ay7+gk+zuUlXtw0LDdsnvSa22z+yE6VR1guu9QmiFvw=";
+    hash = "sha256-dzVHHC5Lsh6rUC+cOyNEe/uHVTzkObhFffgSvFOfKoI=";
   };
 
   nativeBuildInputs = [
@@ -71,7 +71,6 @@ buildPythonPackage rec {
     passlib
     importlib-resources
     wtforms
-    freezegun
   ];
 
   passthru.optional-dependencies = {
@@ -105,6 +104,7 @@ buildPythonPackage rec {
     pony
     pytestCheckHook
     zxcvbn
+    freezegun
   ]
   ++ passthru.optional-dependencies.babel
   ++ passthru.optional-dependencies.common
