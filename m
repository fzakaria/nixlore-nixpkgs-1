From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] tryton: build with pypaBuildHook
Date: Thu, 05 Sep 2024 11:27:51 +0000
Message-ID: <339773.patch.1bc559ed431a@nixpkgs.nixlore.dev>
In-Reply-To: <339773@nixpkgs.nixlore.dev>
References: <339773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339773/commits/1bc559ed431a9556fea8dc370e2eccc736c20133
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/tryton/default.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/office/tryton/default.nix b/pkgs/applications/office/tryton/default.nix
index 88d195af8d40..be1050c1973e 100644
--- a/pkgs/applications/office/tryton/default.nix
+++ b/pkgs/applications/office/tryton/default.nix
@@ -20,21 +20,22 @@
 python3Packages.buildPythonApplication rec {
   pname = "tryton";
   version = "7.2.5";
-
-  disabled = !python3Packages.isPy3k;
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-U6hA6TuIMDTFAZUic60A5IKr/LKxKZEgiTIhkLlTJSw=";
   };
 
+  build-system = [ python3Packages.setuptools ];
+
   nativeBuildInputs = [
     pkg-config
     gobject-introspection
     wrapGAppsHook3
   ];
 
-  propagatedBuildInputs = with python3Packages; [
+  dependencies = with python3Packages; [
     python-dateutil
     pygobject3
     goocalendar
@@ -57,6 +58,8 @@ python3Packages.buildPythonApplication rec {
 
   strictDeps = false;
 
+  pythonImportsCheck = [ "tryton" ];
+
   doCheck = false;
 
   meta = with lib; {
