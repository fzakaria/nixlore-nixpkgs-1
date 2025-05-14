From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.sendgrid: 6.12.0 -> 6.12.2
Date: Wed, 14 May 2025 18:35:27 +0000
Message-ID: <407102.patch.c910e4572c1d@nixpkgs.nixlore.dev>
In-Reply-To: <407102@nixpkgs.nixlore.dev>
References: <407102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407102/commits/c910e4572c1d39a04ef517d4efecd728011fef38
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/sendgrid/sendgrid-python/blob/6.12.2/CHANGELOG.md
---
 .../python-modules/sendgrid/default.nix           | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/sendgrid/default.nix b/pkgs/development/python-modules/sendgrid/default.nix
index f6486bbd1cdb..0240ed4b23d0 100644
--- a/pkgs/development/python-modules/sendgrid/default.nix
+++ b/pkgs/development/python-modules/sendgrid/default.nix
@@ -1,21 +1,22 @@
 {
   lib,
   buildPythonPackage,
+  ecdsa,
   fetchFromGitHub,
   flask,
   pytestCheckHook,
   python-http-client,
   pythonOlder,
   pyyaml,
+  setuptools,
   starkbank-ecdsa,
-  six,
   werkzeug,
 }:
 
 buildPythonPackage rec {
   pname = "sendgrid";
-  version = "6.12.0";
-  format = "setuptools";
+  version = "6.12.2";
+  pyproject = true;
 
   disabled = pythonOlder "3.6";
 
@@ -23,13 +24,15 @@ buildPythonPackage rec {
     owner = pname;
     repo = "sendgrid-python";
     tag = version;
-    hash = "sha256-+1Tkue09C2qqCqN8lbseo2MzVbx+qDE/M/3r3Q6EXYE=";
+    hash = "sha256-p9U/tno5LhcfhhZE4iPspN2Du0RA7vurqwxlZmTwavk=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
+    ecdsa
     python-http-client
     starkbank-ecdsa
-    six
   ];
 
   nativeCheckInputs = [
