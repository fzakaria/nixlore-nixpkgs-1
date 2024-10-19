From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.enocean: remove enum-compat
Date: Sat, 19 Oct 2024 12:55:18 +0000
Message-ID: <349763.patch.aa64cd2505cd@nixpkgs.nixlore.dev>
In-Reply-To: <349763@nixpkgs.nixlore.dev>
References: <349763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349763/commits/aa64cd2505cda153216e829aee4d2b1d99dd96e2
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/enocean/default.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/enocean/default.nix b/pkgs/development/python-modules/enocean/default.nix
index eeef7703dd92..f3511f611115 100644
--- a/pkgs/development/python-modules/enocean/default.nix
+++ b/pkgs/development/python-modules/enocean/default.nix
@@ -1,13 +1,13 @@
 {
   lib,
+  beautifulsoup4,
   buildPythonPackage,
   fetchFromGitHub,
   fetchpatch2,
-  setuptools,
-  beautifulsoup4,
-  enum-compat,
   pyserial,
   pytestCheckHook,
+  pythonOlder,
+  setuptools,
 }:
 
 buildPythonPackage rec {
@@ -15,6 +15,8 @@ buildPythonPackage rec {
   version = "0.60.1";
   pyproject = true;
 
+  disabled = pythonOlder "3.7";
+
   src = fetchFromGitHub {
     owner = "kipe";
     repo = "enocean";
@@ -22,7 +24,10 @@ buildPythonPackage rec {
     hash = "sha256-S62YvRP1bvEzzzMd/jMjIdHAZsUImF9EQhsrPPzebDE=";
   };
 
+  pythonRemoveDeps = [ "enum-compat" ];
+
   patches = [
+    # Replace nose with pytest, https://github.com/kipe/enocean/pull/143
     (fetchpatch2 {
       name = "replace-nose-with-pytest.patch";
       url = "https://github.com/kipe/enocean/commit/e5ca3b70f0920f129219c980ad549d7f3a4576de.patch";
@@ -34,7 +39,6 @@ buildPythonPackage rec {
 
   dependencies = [
     beautifulsoup4
-    enum-compat
     pyserial
   ];
 
