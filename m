From: "Anthony ROUSSEL" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python311Packages.oslo-config: 9.4.0 -> 9.5.0
Date: Mon, 12 Aug 2024 22:01:21 +0000
Message-ID: <334247.patch.0ecfa2b92131@nixpkgs.nixlore.dev>
In-Reply-To: <334247@nixpkgs.nixlore.dev>
References: <334247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334247/commits/0ecfa2b92131ed9c6d45bfef32f0cb129582d708
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/openstack/oslo.config/compare/9.4.0...9.5.0
---
 .../python-modules/oslo-config/default.nix            | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/oslo-config/default.nix b/pkgs/development/python-modules/oslo-config/default.nix
index 172c7a56b9a7..c799b6c67f30 100644
--- a/pkgs/development/python-modules/oslo-config/default.nix
+++ b/pkgs/development/python-modules/oslo-config/default.nix
@@ -9,19 +9,20 @@
   pyyaml,
   requests,
   rfc3986,
+  setuptools,
   stevedore,
   callPackage,
 }:
 
 buildPythonPackage rec {
   pname = "oslo-config";
-  version = "9.4.0";
-  format = "setuptools";
+  version = "9.5.0";
+  pyproject = true;
 
   src = fetchPypi {
     pname = "oslo.config";
     inherit version;
-    hash = "sha256-NbEaZhtgjttQMF2tkeTjCBnZDveUt9fbpb2LLvLrjA0=";
+    hash = "sha256-qlAARIhrbFX3ZXfLWpNJKkWWxfkoM3Z2DqeFLMScmaM=";
   };
 
   postPatch = ''
@@ -30,7 +31,9 @@ buildPythonPackage rec {
     rm test-requirements.txt
   '';
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     debtcollector
     netaddr
     oslo-i18n
