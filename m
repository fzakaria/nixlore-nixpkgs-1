From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python312Packages.reflex: 0.5.9 -> 0.5.10
Date: Sat, 31 Aug 2024 15:42:51 +0000
Message-ID: <338645.patch.d2349864548c@nixpkgs.nixlore.dev>
In-Reply-To: <338645@nixpkgs.nixlore.dev>
References: <338645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338645/commits/d2349864548cdae4c660f3412691fddd02fbd9f7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/reflex-dev/reflex/compare/refs/tags/v0.5.9...v0.5.10

Changelog: https://github.com/reflex-dev/reflex/releases/tag/refs/tags/v0.5.10
---
 .../python-modules/reflex/default.nix         | 20 ++++++++++++++-----
 1 file changed, 15 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/reflex/default.nix b/pkgs/development/python-modules/reflex/default.nix
index 75b5198e0663..4477af34fad9 100644
--- a/pkgs/development/python-modules/reflex/default.nix
+++ b/pkgs/development/python-modules/reflex/default.nix
@@ -27,7 +27,9 @@
   python-engineio,
   python-multipart,
   python-socketio,
+  pythonOlder,
   redis,
+  reflex-chakra,
   reflex-hosting-cli,
   rich,
   sqlmodel,
@@ -44,17 +46,23 @@
 
 buildPythonPackage rec {
   pname = "reflex";
-  version = "0.5.9";
+  version = "0.5.10";
   pyproject = true;
 
+  disabled = pythonOlder "3.8";
+
   src = fetchFromGitHub {
     owner = "reflex-dev";
     repo = "reflex";
-    rev = "v${version}";
-    hash = "sha256-QeEggHPilCLjUQ76AYDkqdf1iWLwCyAYTnf17RdhDq0=";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-8nwVB5FthDbhQRO663vRTqT8KPtStbdSgEoZ75EnhmE=";
   };
 
-  pythonRelaxDeps = [ "fastapi" ];
+  pythonRelaxDeps = [
+    "fastapi"
+    "gunicorn"
+  ];
+
   pythonRemoveDeps = [
     "setuptools"
     "build"
@@ -80,6 +88,7 @@ buildPythonPackage rec {
     python-multipart
     python-socketio
     redis
+    reflex-chakra
     reflex-hosting-cli
     rich
     sqlmodel
@@ -106,7 +115,7 @@ buildPythonPackage rec {
   ];
 
   disabledTests = [
-    # touches network
+    # Tests touche network
     "test_find_and_check_urls"
     "test_event_actions"
     "test_upload_file"
@@ -118,6 +127,7 @@ buildPythonPackage rec {
     "test_preprocess" # KeyError: 'reflex___state____state'
     "test_send" # AssertionError: Expected 'post' to have been called once. Called 0 times.
   ];
+
   disabledTestPaths = [
     "benchmarks/"
     "integration/"
