From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] python313Packages.ldapdomaindump: refactor
Date: Fri, 20 Jun 2025 20:04:28 +0000
Message-ID: <418520.patch.26839daeca4d@nixpkgs.nixlore.dev>
In-Reply-To: <418520@nixpkgs.nixlore.dev>
References: <418520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418520/commits/26839daeca4d151d77628625603e7a8eaf4e6787
X-GitHub-Login: michaelBelsanti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- adopt
---
 .../python-modules/ldapdomaindump/default.nix    | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/ldapdomaindump/default.nix b/pkgs/development/python-modules/ldapdomaindump/default.nix
index a762297e9951..b81b2dddafa8 100644
--- a/pkgs/development/python-modules/ldapdomaindump/default.nix
+++ b/pkgs/development/python-modules/ldapdomaindump/default.nix
@@ -4,15 +4,13 @@
   fetchFromGitHub,
   dnspython,
   ldap3,
-  pythonOlder,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "ldapdomaindump";
   version = "0.10.0-unstable-2025-04-06";
-  format = "setuptools";
-
-  disabled = pythonOlder "3.6";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "dirkjanm";
@@ -21,12 +19,14 @@ buildPythonPackage rec {
     hash = "sha256-gb/3gtXPQ86bkvunvj1wonxYAFHKkCh2H5dmSNTgz5g=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     dnspython
     ldap3
   ];
 
-  # requires ldap server
+  # Tests require LDAP server
   doCheck = false;
 
   pythonImportsCheck = [ "ldapdomaindump" ];
@@ -34,8 +34,8 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Active Directory information dumper via LDAP";
     homepage = "https://github.com/dirkjanm/ldapdomaindump/";
-    changelog = "https://github.com/dirkjanm/ldapdomaindump/releases/tag/v${version}";
+    changelog = "https://github.com/dirkjanm/ldapdomaindump/releases/tag/${src.rev}";
     license = licenses.mit;
-    maintainers = [ ];
+    maintainers = with maintainers; [ fab ];
   };
 }
