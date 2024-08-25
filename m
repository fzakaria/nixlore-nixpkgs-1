From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 081/100] python312Packages.cachecontrol: 0.14.0 -> 0.14.1
Date: Sun, 25 Aug 2024 21:14:33 +0000
Message-ID: <337340.patch.31c6a65ecad4@nixpkgs.nixlore.dev>
In-Reply-To: <337340@nixpkgs.nixlore.dev>
References: <337340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337340/commits/31c6a65ecad402b4bb69e55a4e42abd1a187ec1a
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ionrock/cachecontrol/compare/refs/tags/v0.14.0...v0.14.1

Changelog: https://github.com/psf/cachecontrol/releases/tag/v0.14.1
---
 .../python-modules/cachecontrol/default.nix            | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/cachecontrol/default.nix b/pkgs/development/python-modules/cachecontrol/default.nix
index 1f749cfb3132..e498a3ad09a2 100644
--- a/pkgs/development/python-modules/cachecontrol/default.nix
+++ b/pkgs/development/python-modules/cachecontrol/default.nix
@@ -15,10 +15,10 @@
 
 buildPythonPackage rec {
   pname = "cachecontrol";
-  version = "0.14.0";
+  version = "0.14.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.7";
+  disabled = pythonOlder "3.8";
 
   __darwinAllowLocalNetworking = true;
 
@@ -26,12 +26,12 @@ buildPythonPackage rec {
     owner = "ionrock";
     repo = "cachecontrol";
     rev = "refs/tags/v${version}";
-    hash = "sha256-myyqiUGna+5S2GJGnwZTOfLh49NhjfHAvpUB49dQbgY=";
+    hash = "sha256-qeTq2NfMOmNtjBItLmjxlaxqqy/Uvb6JfBpCBRvRLh4=";
   };
 
-  nativeBuildInputs = [ flit-core ];
+  build-system = [ flit-core ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     msgpack
     requests
   ];
