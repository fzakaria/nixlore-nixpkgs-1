From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.geventhttpclient: 2.3.1 -> 2.3.3
Date: Sat, 04 Jan 2025 18:57:45 +0000
Message-ID: <370939.patch.900349d854bd@nixpkgs.nixlore.dev>
In-Reply-To: <370939@nixpkgs.nixlore.dev>
References: <370939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370939/commits/900349d854bde6acc3f13962ac77ac9d00ccde8f
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/geventhttpclient/geventhttpclient/compare/refs/tags/2.3.1...2.3.3

Changelog: https://github.com/geventhttpclient/geventhttpclient/releases/tag/2.3.3
---
 .../python-modules/geventhttpclient/default.nix    | 14 +++++---------
 1 file changed, 5 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/geventhttpclient/default.nix b/pkgs/development/python-modules/geventhttpclient/default.nix
index 3e9c51c7dcd1..d3a615957f55 100644
--- a/pkgs/development/python-modules/geventhttpclient/default.nix
+++ b/pkgs/development/python-modules/geventhttpclient/default.nix
@@ -15,18 +15,18 @@
 
 buildPythonPackage rec {
   pname = "geventhttpclient";
-  version = "2.3.1";
+  version = "2.3.3";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
+  disabled = pythonOlder "3.9";
 
   src = fetchFromGitHub {
     owner = "geventhttpclient";
     repo = "geventhttpclient";
-    rev = "refs/tags/${version}";
+    tag = version;
     # TODO: unvendor llhttp
     fetchSubmodules = true;
-    hash = "sha256-uOGnwPbvTam14SFTUT0UrwxHfP4a5cn3a7EhLoGBUrA=";
+    hash = "sha256-0ltTmF09EKs+55Mitfe5vxPjmCtnhla6q6SAvhyIQPk=";
   };
 
   build-system = [ setuptools ];
@@ -48,10 +48,6 @@ buildPythonPackage rec {
 
   __darwinAllowLocalNetworking = true;
 
-  preCheck = ''
-    rm -rf geventhttpclient
-  '';
-
   pytestFlagsArray = [ "-m 'not network'" ];
 
   pythonImportsCheck = [ "geventhttpclient" ];
@@ -59,7 +55,7 @@ buildPythonPackage rec {
   meta = with lib; {
     homepage = "https://github.com/geventhttpclient/geventhttpclient";
     description = "High performance, concurrent HTTP client library using gevent";
-    changelog = "https://github.com/geventhttpclient/geventhttpclient/releases/tag/${version}";
+    changelog = "https://github.com/geventhttpclient/geventhttpclient/releases/tag/${src.tag}";
     license = licenses.mit;
     maintainers = with maintainers; [ koral ];
   };
