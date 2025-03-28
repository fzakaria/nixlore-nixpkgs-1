From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python312Packages.ibis-framework: cleanup
Date: Fri, 28 Mar 2025 17:00:25 +0000
Message-ID: <394048.patch.c3be1a15772b@nixpkgs.nixlore.dev>
In-Reply-To: <394048@nixpkgs.nixlore.dev>
References: <394048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394048/commits/c3be1a15772b9f84009f927376db77dea601dead
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ibis-framework/default.nix       | 13 ++++---------
 1 file changed, 4 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/ibis-framework/default.nix b/pkgs/development/python-modules/ibis-framework/default.nix
index 46fa8a4fc2c3..2568b2fc309c 100644
--- a/pkgs/development/python-modules/ibis-framework/default.nix
+++ b/pkgs/development/python-modules/ibis-framework/default.nix
@@ -1,7 +1,6 @@
 {
   lib,
   buildPythonPackage,
-  pythonOlder,
   fetchFromGitHub,
   fetchpatch,
 
@@ -86,7 +85,6 @@ let
   ];
 
   ibisTestingData = fetchFromGitHub {
-    name = "ibis-testing-data";
     owner = "ibis-project";
     repo = "testing-data";
     # https://github.com/ibis-project/ibis/blob/9.5.0/nix/overlay.nix#L20-L26
@@ -100,12 +98,9 @@ buildPythonPackage rec {
   version = "9.5.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
-    name = "ibis-source";
-    repo = "ibis";
     owner = "ibis-project";
+    repo = "ibis";
     tag = version;
     hash = "sha256-6ebw/E3jZFMHKqC5ZY//2Ke0NrklyoGp5JGKBfDxy40=";
   };
@@ -344,11 +339,11 @@ buildPythonPackage rec {
     examples = [ pins ] ++ pins.optional-dependencies.gcs;
   };
 
-  meta = with lib; {
+  meta = {
     description = "Productivity-centric Python Big Data Framework";
     homepage = "https://github.com/ibis-project/ibis";
     changelog = "https://github.com/ibis-project/ibis/blob/${version}/docs/release_notes.md";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ cpcloud ];
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ cpcloud ];
   };
 }
