From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.total-connect-client: 2025.1.4 -> 2025.5
Date: Tue, 06 May 2025 12:57:14 +0000
Message-ID: <404628.patch.97aaaec26079@nixpkgs.nixlore.dev>
In-Reply-To: <404628@nixpkgs.nixlore.dev>
References: <404628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404628/commits/97aaaec26079b403a513e139a50eafea349bb692
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/craigjmidwinter/total-connect-client/compare/refs/tags/2025.1.4...refs/tags/2025.5

Changelog: https://github.com/craigjmidwinter/total-connect-client/releases/tag/2025.5
---
 .../total-connect-client/default.nix             | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/total-connect-client/default.nix b/pkgs/development/python-modules/total-connect-client/default.nix
index 79c1d1860437..5aee11cd113e 100644
--- a/pkgs/development/python-modules/total-connect-client/default.nix
+++ b/pkgs/development/python-modules/total-connect-client/default.nix
@@ -7,13 +7,14 @@
   pytestCheckHook,
   pythonOlder,
   requests-mock,
+  requests-oauthlib,
   setuptools,
   zeep,
 }:
 
 buildPythonPackage rec {
   pname = "total-connect-client";
-  version = "2025.1.4";
+  version = "2025.5";
   pyproject = true;
 
   disabled = pythonOlder "3.10";
@@ -22,16 +23,15 @@ buildPythonPackage rec {
     owner = "craigjmidwinter";
     repo = "total-connect-client";
     tag = version;
-    hash = "sha256-zzSYi/qhHmugH30bnYHK9lCBVN5wuv6n9rvaZC/sIag=";
+    hash = "sha256-xVpR5gd185eZBoqUhVVcFGPbPFjCavwOZP7yFObzGic=";
   };
 
   build-system = [ setuptools ];
 
-  pythonRelaxDeps = [ "pycryptodome" ];
-
   dependencies = [
     pycryptodome
     pyjwt
+    requests-oauthlib
     zeep
   ];
 
@@ -42,11 +42,11 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "total_connect_client" ];
 
-  meta = with lib; {
+  meta = {
     description = "Interact with Total Connect 2 alarm systems";
     homepage = "https://github.com/craigjmidwinter/total-connect-client";
-    changelog = "https://github.com/craigjmidwinter/total-connect-client/releases/tag/${version}";
-    license = licenses.mit;
-    maintainers = with maintainers; [ dotlambda ];
+    changelog = "https://github.com/craigjmidwinter/total-connect-client/releases/tag/${src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ dotlambda ];
   };
 }
