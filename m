From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.west: switch to pypa builder
Date: Sat, 02 Nov 2024 14:39:04 +0000
Message-ID: <353140.patch.ca41496d7e05@nixpkgs.nixlore.dev>
In-Reply-To: <353140@nixpkgs.nixlore.dev>
References: <353140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353140/commits/ca41496d7e0563ef8e530b80b99323bd85795aa4
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/west/default.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/west/default.nix b/pkgs/development/python-modules/west/default.nix
index fdeefb3b4595..d8823b927bb0 100644
--- a/pkgs/development/python-modules/west/default.nix
+++ b/pkgs/development/python-modules/west/default.nix
@@ -1,8 +1,8 @@
 {
   lib,
   buildPythonPackage,
+  setuptools,
   colorama,
-  configobj,
   fetchPypi,
   packaging,
   pykwalify,
@@ -13,7 +13,7 @@
 buildPythonPackage rec {
   pname = "west";
   version = "1.3.0";
-  format = "setuptools";
+  pyproject = true;
 
   disabled = pythonOlder "3.9";
 
@@ -22,9 +22,10 @@ buildPythonPackage rec {
     hash = "sha256-iTIANL6HCZ0W519HYKwNHtZ+iXiSjkaKuZPj+6DP6S8=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     colorama
-    configobj
     packaging
     pyyaml
     pykwalify
