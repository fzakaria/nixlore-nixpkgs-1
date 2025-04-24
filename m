From: "Sylvain Fankhauser" <sephi@nibelheim.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-admin-sortable2: add missing JS file
Date: Thu, 24 Apr 2025 08:52:56 +0000
Message-ID: <401356.patch.1702dbf1a7c2@nixpkgs.nixlore.dev>
In-Reply-To: <401356@nixpkgs.nixlore.dev>
References: <401356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401356/commits/1702dbf1a7c25df57c7aa3165a2c3d3724182f20
X-GitHub-Login: sephii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../django-admin-sortable2/default.nix        | 32 ++++++++++++++++---
 1 file changed, 27 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/django-admin-sortable2/default.nix b/pkgs/development/python-modules/django-admin-sortable2/default.nix
index 4c1109b10be5..3687449e4b8e 100644
--- a/pkgs/development/python-modules/django-admin-sortable2/default.nix
+++ b/pkgs/development/python-modules/django-admin-sortable2/default.nix
@@ -1,18 +1,15 @@
 {
   lib,
+  buildNpmPackage,
   buildPythonPackage,
   pythonOlder,
   fetchFromGitHub,
   setuptools,
   django,
 }:
-
-buildPythonPackage rec {
+let
   pname = "django-admin-sortable2";
   version = "2.2.6";
-  pyproject = true;
-
-  disabled = pythonOlder "3.9";
 
   src = fetchFromGitHub {
     owner = "jrief";
@@ -21,10 +18,35 @@ buildPythonPackage rec {
     hash = "sha256-MIxZ33Q8dHo102zvQqMiOlxtPjkenQQYTRyXJOHdCqE=";
   };
 
+  assets = buildNpmPackage {
+    pname = "${pname}-assets";
+    inherit version src;
+    npmDepsHash = "sha256-zM2iSCrGX5sS7Ysmmo8nR+/V9pMOatN6DX/G+hGdFEU=";
+
+    installPhase = ''
+      runHook preInstall
+
+      install -Dm644 adminsortable2/static/adminsortable2/js/*.js -t $out
+
+      runHook postInstall
+    '';
+  };
+in
+
+buildPythonPackage rec {
+  inherit pname version src;
+  pyproject = true;
+
+  disabled = pythonOlder "3.9";
+
   build-system = [ setuptools ];
 
   dependencies = [ django ];
 
+  preBuild = ''
+    install -Dm644 ${assets}/*.js -t adminsortable2/static/adminsortable2/js
+  '';
+
   pythonImportsCheck = [ "adminsortable2" ];
 
   # Tests are very slow (end-to-end with playwright)
