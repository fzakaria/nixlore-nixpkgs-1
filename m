From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.id: 1.4.0 -> 1.5.0
Date: Fri, 06 Dec 2024 23:34:06 +0000
Message-ID: <362612.patch.d1caef8c5b77@nixpkgs.nixlore.dev>
In-Reply-To: <362612@nixpkgs.nixlore.dev>
References: <362612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362612/commits/d1caef8c5b77511547065c8debcae056f68ad637
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: di/id@refs/tags/v1.4.0...v1.5.0

Changelog: https://github.com/di/id/blob/1.5.0/CHANGELOG.md
---
 pkgs/development/python-modules/id/default.nix | 10 +++-------
 1 file changed, 3 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/id/default.nix b/pkgs/development/python-modules/id/default.nix
index 7ca8930f4fc4..85e9742c98db 100644
--- a/pkgs/development/python-modules/id/default.nix
+++ b/pkgs/development/python-modules/id/default.nix
@@ -4,7 +4,6 @@
   fetchFromGitHub,
   flit-core,
   pretend,
-  pydantic,
   pytestCheckHook,
   pythonOlder,
   requests,
@@ -12,7 +11,7 @@
 
 buildPythonPackage rec {
   pname = "id";
-  version = "1.4.0";
+  version = "1.5.0";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -21,15 +20,12 @@ buildPythonPackage rec {
     owner = "di";
     repo = "id";
     rev = "refs/tags/v${version}";
-    hash = "sha256-lmUBy0hJAxfF65RcBP7tTizrg8j2Zypu4sKgOUQCYh8=";
+    hash = "sha256-6Vkbs/i1roAtPGwLxdM+XKDrMTo0+NfVpAUpw6GPg9U=";
   };
 
   build-system = [ flit-core ];
 
-  dependencies = [
-    pydantic
-    requests
-  ];
+  dependencies = [ requests ];
 
   nativeCheckInputs = [
     pretend
