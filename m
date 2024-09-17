From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.impacket: 0.11.0 -> 0.12.0
Date: Tue, 17 Sep 2024 12:45:11 +0000
Message-ID: <342531.patch.12242b0ad2d5@nixpkgs.nixlore.dev>
In-Reply-To: <342531@nixpkgs.nixlore.dev>
References: <342531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342531/commits/12242b0ad2d58ed4c4737fae6ce0296881ae5b94
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/fortra/impacket/releases/tag/impacket_0_12_0
---
 pkgs/development/python-modules/impacket/default.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/impacket/default.nix b/pkgs/development/python-modules/impacket/default.nix
index 8cd34b50f828..b9ca971b1e4c 100644
--- a/pkgs/development/python-modules/impacket/default.nix
+++ b/pkgs/development/python-modules/impacket/default.nix
@@ -8,6 +8,7 @@
   ldap3,
   ldapdomaindump,
   pyasn1,
+  pyasn1-modules,
   pycryptodomex,
   pyopenssl,
   pythonOlder,
@@ -18,16 +19,18 @@
 
 buildPythonPackage rec {
   pname = "impacket";
-  version = "0.11.0";
+  version = "0.12.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.7";
+  disabled = pythonOlder "3.8";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-7kA5tNKu3o9fZEeLxZ+qyGA2eWviTeqNwY8An7CQXko=";
+    hash = "sha256-iVh9G4NqUiDXSEjJNHV5YrOCiG3KixtKDETWk/JgBkM=";
   };
 
+  pythonRelaxDeps = [ "pyopenssl" ];
+
   build-system = [ setuptools ];
 
   dependencies = [
@@ -37,6 +40,7 @@ buildPythonPackage rec {
     ldap3
     ldapdomaindump
     pyasn1
+    pyasn1-modules
     pycryptodomex
     pyopenssl
     setuptools
