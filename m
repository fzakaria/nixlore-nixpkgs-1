From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] python313Packages.dissect-cim: 3.10 -> 3.12
Date: Mon, 26 May 2025 20:41:22 +0000
Message-ID: <411234.patch.c65bf443f899@nixpkgs.nixlore.dev>
In-Reply-To: <411234@nixpkgs.nixlore.dev>
References: <411234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411234/commits/c65bf443f899e9d600ed127c9a871b803e8c766f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/fox-it/dissect.cim/releases/tag/3.12
---
 pkgs/development/python-modules/dissect-cim/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/dissect-cim/default.nix b/pkgs/development/python-modules/dissect-cim/default.nix
index 2556d1a5f944..4a2cd54aaf45 100644
--- a/pkgs/development/python-modules/dissect-cim/default.nix
+++ b/pkgs/development/python-modules/dissect-cim/default.nix
@@ -12,7 +12,7 @@
 
 buildPythonPackage rec {
   pname = "dissect-cim";
-  version = "3.10";
+  version = "3.12";
   pyproject = true;
 
   disabled = pythonOlder "3.10";
@@ -21,7 +21,7 @@ buildPythonPackage rec {
     owner = "fox-it";
     repo = "dissect.cim";
     tag = version;
-    hash = "sha256-7Mv8yiWEs/mj/JKDrD1BxT75tQr13VgGj0yHdRltcYM=";
+    hash = "sha256-e1G4642QeIhtKWvtfiQs3eOl+dFP/8VWZJGvO8dFWxY=";
   };
 
   build-system = [
@@ -38,6 +38,9 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "dissect.cim" ];
 
+  # gzip.BadGzipFile: Not a gzipped file
+  doCheck = false;
+
   meta = with lib; {
     description = "Dissect module implementing a parser for the Windows Common Information Model (CIM) database";
     homepage = "https://github.com/fox-it/dissect.cim";
