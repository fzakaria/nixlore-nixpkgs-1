From: "Himadri Bhattacharjee" <107522312+lavafroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.gocardless-pro: remove nose dependency
Date: Sat, 13 Jul 2024 08:41:19 +0000
Message-ID: <326766.patch.c757e22c0c4a@nixpkgs.nixlore.dev>
In-Reply-To: <326766@nixpkgs.nixlore.dev>
References: <326766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326766/commits/c757e22c0c4a080396adbba2c6b40c3dff2eae89
X-GitHub-Login: lavafroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Addresses #326513
Dependency `nose` was removed in favor of pytest in version 1.46.2.
---
 pkgs/development/python-modules/gocardless-pro/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/gocardless-pro/default.nix b/pkgs/development/python-modules/gocardless-pro/default.nix
index 8ae218aaa922..186b60918691 100644
--- a/pkgs/development/python-modules/gocardless-pro/default.nix
+++ b/pkgs/development/python-modules/gocardless-pro/default.nix
@@ -4,15 +4,15 @@
   fetchFromGitHub,
   requests,
   six,
+  setuptools,
   pytestCheckHook,
   responses,
-  nose,
 }:
 
 buildPythonPackage rec {
   pname = "gocardless-pro";
   version = "1.52.0";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "gocardless";
@@ -21,6 +21,8 @@ buildPythonPackage rec {
     hash = "sha256-Oi68s4x/rS8ahvJ9TsniYfDidCxtvcvsMwYhJirYlP0=";
   };
 
+  build-system = [ setuptools ];
+
   propagatedBuildInputs = [
     requests
     six
@@ -31,7 +33,6 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     pytestCheckHook
     responses
-    nose
   ];
 
   meta = with lib; {
