From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.rising: patch for python 3.12
Date: Tue, 03 Sep 2024 05:44:40 +0000
Message-ID: <339178.patch.b59af8aadf76@nixpkgs.nixlore.dev>
In-Reply-To: <339178@nixpkgs.nixlore.dev>
References: <339178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339178/commits/b59af8aadf76f4b18aaff3df595faaed9d0bb8df
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rising/default.nix | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/rising/default.nix b/pkgs/development/python-modules/rising/default.nix
index 2c96fbf92eda..0e876aecbb05 100644
--- a/pkgs/development/python-modules/rising/default.nix
+++ b/pkgs/development/python-modules/rising/default.nix
@@ -3,6 +3,9 @@
   buildPythonPackage,
   fetchFromGitHub,
 
+  # build-system
+  versioneer,
+
   # dependencies
   lightning-utilities,
   numpy,
@@ -15,8 +18,6 @@
   pytestCheckHook,
 
   stdenv,
-
-  pythonAtLeast,
 }:
 
 buildPythonPackage rec {
@@ -33,6 +34,13 @@ buildPythonPackage rec {
 
   pythonRelaxDeps = [ "lightning-utilities" ];
 
+  # Remove vendorized versioneer (incompatible with python 3.12)
+  postPatch = ''
+    rm versioneer.py
+  '';
+
+  build-system = [ versioneer ];
+
   dependencies = [
     lightning-utilities
     numpy
@@ -66,7 +74,5 @@ buildPythonPackage rec {
     homepage = "https://rising.rtfd.io";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ bcdarwin ];
-    # AttributeError: module 'configparser' has no attribute 'SafeConfigParser'. Did you mean: 'RawConfigParser'?
-    broken = pythonAtLeast "3.12";
   };
 }
