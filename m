From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python311Packages.flask-mail: 0.9.1 -> 0.10.0
Date: Sun, 26 May 2024 07:22:30 +0000
Message-ID: <314780.patch.11c95d575169@nixpkgs.nixlore.dev>
In-Reply-To: <314780@nixpkgs.nixlore.dev>
References: <314780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314780/commits/11c95d5751690d0ebe3acd2e494473bb17aa9dcf
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pallets-eco/flask-mail/compare/0.9.1...0.10.0

Changelog: https://github.com/pallets-eco/flask-mail/blob/0.10.0/CHANGES.md
---
 .../python-modules/flask-mail/default.nix     | 30 ++++++++-----------
 1 file changed, 12 insertions(+), 18 deletions(-)

diff --git a/pkgs/development/python-modules/flask-mail/default.nix b/pkgs/development/python-modules/flask-mail/default.nix
index a9c7c0b41421..0090086f77a8 100644
--- a/pkgs/development/python-modules/flask-mail/default.nix
+++ b/pkgs/development/python-modules/flask-mail/default.nix
@@ -1,41 +1,35 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
   blinker,
+  flit-core,
   flask,
-  mock,
-  nose,
-  speaklater,
 }:
 
 buildPythonPackage rec {
   pname = "flask-mail";
-  version = "0.9.1";
-  format = "setuptools";
-
+  version = "0.10.0";
   meta = {
     description = "Flask-Mail is a Flask extension providing simple email sending capabilities.";
     homepage = "https://pypi.python.org/pypi/Flask-Mail";
     license = lib.licenses.bsd3;
   };
+  pyproject = true;
 
-  src = fetchPypi {
-    pname = "Flask-Mail";
-    inherit version;
-    hash = "sha256-IuXrmpQL9Ae88wQQ7MNwjzxWzESynDThcm/oUAaTX0E=";
+  src = fetchFromGitHub {
+    owner = "pallets-eco";
+    repo = "flask-mail";
+    rev = "refs/tags/${version}";
+    hash = "sha256-G2Z8dj1/IuLsZoNJVrL6LYu0XjTEHtWB9Z058aqG9Ic=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [ flit-core ];
+
+  dependencies = [
     blinker
     flask
   ];
-  buildInputs = [
-    blinker
-    mock
-    nose
-    speaklater
-  ];
 
   doCheck = false;
 }
