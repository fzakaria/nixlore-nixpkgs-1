From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.taxi: switch to pypa builder
Date: Sat, 02 Nov 2024 15:55:13 +0000
Message-ID: <353155.patch.0d0d64b18552@nixpkgs.nixlore.dev>
In-Reply-To: <353155@nixpkgs.nixlore.dev>
References: <353155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353155/commits/0d0d64b185526f22920e276a1f7c90e04bb82657
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/taxi/default.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/taxi/default.nix b/pkgs/development/python-modules/taxi/default.nix
index 6b7523b30174..6fd45eef85eb 100644
--- a/pkgs/development/python-modules/taxi/default.nix
+++ b/pkgs/development/python-modules/taxi/default.nix
@@ -3,9 +3,8 @@
   buildPythonPackage,
   fetchFromGitHub,
   appdirs,
-  requests,
   click,
-  setuptools,
+  flit-core,
   pytestCheckHook,
   freezegun,
 }:
@@ -13,7 +12,7 @@
 buildPythonPackage rec {
   pname = "taxi";
   version = "6.3.1";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "sephii";
@@ -22,11 +21,11 @@ buildPythonPackage rec {
     hash = "sha256-QB88RpgzrQy7DGeRdMHC2SV5Esp/r5LZtlaY5C8vJxw=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [ flit-core ];
+
+  dependencies = [
     appdirs
-    requests
     click
-    setuptools
   ];
 
   nativeCheckInputs = [
