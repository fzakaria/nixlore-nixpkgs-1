From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.nad-receiver: add standard-telnetlib for Python 3.13
Date: Thu, 09 Jan 2025 13:17:23 +0000
Message-ID: <372368.patch.1c7a42f67817@nixpkgs.nixlore.dev>
In-Reply-To: <372368@nixpkgs.nixlore.dev>
References: <372368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372368/commits/1c7a42f6781774fad70c7b57dee7c5a33d6ab9f1
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nad-receiver/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/nad-receiver/default.nix b/pkgs/development/python-modules/nad-receiver/default.nix
index 5b8e4e0b6e9a..35b6cacf54f8 100644
--- a/pkgs/development/python-modules/nad-receiver/default.nix
+++ b/pkgs/development/python-modules/nad-receiver/default.nix
@@ -1,11 +1,13 @@
 {
   lib,
-  pyserial,
   buildPythonPackage,
   fetchFromGitHub,
+  pyserial,
   pytestCheckHook,
   pythonAtLeast,
+  pythonOlder,
   setuptools,
+  standard-telnetlib,
 }:
 
 buildPythonPackage rec {
@@ -13,6 +15,8 @@ buildPythonPackage rec {
   version = "0.3.0";
   pyproject = true;
 
+  disabled = pythonOlder "3.7";
+
   src = fetchFromGitHub {
     owner = "joopert";
     repo = "nad_receiver";
@@ -22,7 +26,7 @@ buildPythonPackage rec {
 
   build-system = [ setuptools ];
 
-  dependencies = [ pyserial ];
+  dependencies = [ pyserial ] ++ lib.optionals (pythonAtLeast "3.13") [ standard-telnetlib ];
 
   nativeCheckInputs = [ pytestCheckHook ];
 
