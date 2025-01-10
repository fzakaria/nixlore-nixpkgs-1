From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 051/100] python3.pkgs.service-identity: 24.1.0 -> 24.2.0
Date: Fri, 10 Jan 2025 23:23:09 +0000
Message-ID: <372782.patch.bcc221a47108@nixpkgs.nixlore.dev>
In-Reply-To: <372782@nixpkgs.nixlore.dev>
References: <372782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372782/commits/bcc221a471084e8e770093283148bdcc06e9bbe6
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/pyca/service-identity/releases/tag/24.2.0
---
 .../python-modules/service-identity/default.nix            | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/service-identity/default.nix b/pkgs/development/python-modules/service-identity/default.nix
index f620568e1fa1..565655c5678c 100644
--- a/pkgs/development/python-modules/service-identity/default.nix
+++ b/pkgs/development/python-modules/service-identity/default.nix
@@ -12,11 +12,12 @@
   pyasn1-modules,
   pytestCheckHook,
   pythonOlder,
+  pyopenssl,
 }:
 
 buildPythonPackage rec {
   pname = "service-identity";
-  version = "24.1.0";
+  version = "24.2.0";
   format = "pyproject";
 
   disabled = pythonOlder "3.8";
@@ -25,7 +26,7 @@ buildPythonPackage rec {
     owner = "pyca";
     repo = pname;
     tag = version;
-    hash = "sha256-ibi9hls/VnVePv4fF2CyxI22P1RX6QpCwyeENWVPkx4=";
+    hash = "sha256-onxCUWqGVeenLqB5lpUpj3jjxTM61ogXCQOGnDnClT4=";
   };
 
   nativeBuildInputs = [
@@ -42,6 +43,8 @@ buildPythonPackage rec {
     pyasn1-modules
   ];
 
+  checkInputs = [ pyopenssl ];
+
   nativeCheckInputs = [ pytestCheckHook ];
 
   pythonImportsCheck = [ "service_identity" ];
