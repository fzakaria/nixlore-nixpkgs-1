From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] python312Packages.courlan: 1.0.0 -> 1.1.0
Date: Sat, 11 May 2024 20:31:18 +0000
Message-ID: <310924.patch.3e6c1b075ca3@nixpkgs.nixlore.dev>
In-Reply-To: <310924@nixpkgs.nixlore.dev>
References: <310924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310924/commits/3e6c1b075ca3ed8e414a4006f70857cf0b37ae7e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/adbar/courlan/blob/v1.1.0/HISTORY.md
---
 pkgs/development/python-modules/courlan/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/courlan/default.nix b/pkgs/development/python-modules/courlan/default.nix
index bd73aad1977d..4320836769aa 100644
--- a/pkgs/development/python-modules/courlan/default.nix
+++ b/pkgs/development/python-modules/courlan/default.nix
@@ -1,4 +1,5 @@
 { lib
+, babel
 , buildPythonPackage
 , fetchPypi
 , langcodes
@@ -10,17 +11,18 @@
 
 buildPythonPackage rec {
   pname = "courlan";
-  version = "1.0.0";
+  version = "1.1.0";
   format = "setuptools";
 
   disabled = pythonOlder "3.6";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-PDVRHDZSXLL5Qc1nCbejp0LtlfC55WyX7sDBb9wDUYM=";
+    hash = "sha256-1wZoQzTxi+StofvVfyaArfADZkj22ECFL3pIItOt/Y0=";
   };
 
   propagatedBuildInputs = [
+    babel
     langcodes
     tld
     urllib3
