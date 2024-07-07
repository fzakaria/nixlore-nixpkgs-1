From: "tahanonu" <tochipreciousahan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] python312Packages.cpe: init at 1.2.1
Date: Sun, 07 Jul 2024 06:54:11 +0000
Message-ID: <325189.patch.9a071b8811ab@nixpkgs.nixlore.dev>
In-Reply-To: <325189@nixpkgs.nixlore.dev>
References: <325189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325189/commits/9a071b8811ab1171b54da896a68b4936a753fa5d
X-GitHub-Login: Tochiaha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cpe/default.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/cpe/default.nix b/pkgs/development/python-modules/cpe/default.nix
index 51d81d6d3da9..692cf5b6b604 100644
--- a/pkgs/development/python-modules/cpe/default.nix
+++ b/pkgs/development/python-modules/cpe/default.nix
@@ -1,4 +1,4 @@
-{ lib, fetchFromGitHub, buildPythonPackage, pytest, sphinx, setuptools }:
+{ lib, fetchFromGitHub, buildPythonPackage, sphinx, setuptools }:
 
 buildPythonPackage rec {
   pname = "cpe";
@@ -8,25 +8,23 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "nilp0inter";
     repo = "cpe";
-    rev = "v${version}";
+    rev = "refs/tags/v${version}";
     hash = "sha256-1hTOMbsL1089/yPZbAIs5OgjtEzCBlFv2hGi+u4hV/k=";
   };
 
   build-system = [ setuptools ];
 
-  dependencies = [ sphinx pytest ];
+  dependencies = [ sphinx ];
 
   pythonImportsCheck = [ "cpe" ];
 
-  # no test
   doCheck = false;
 
   meta = {
     description = "Common platform enumeration for python";
     homepage = "https://github.com/nilp0inter/cpe";
-    license = lib.licenses.gpl3;
+    license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ tochiaha ];
-    platforms = lib.platforms.all;
   };
 }
 
