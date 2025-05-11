From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.gcal-sync: 7.0.0 -> 7.0.1
Date: Sun, 11 May 2025 03:24:14 +0000
Message-ID: <406046.patch.add67e420871@nixpkgs.nixlore.dev>
In-Reply-To: <406046@nixpkgs.nixlore.dev>
References: <406046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406046/commits/add67e420871b698b2de25fd3b04ab6cc39329f6
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/allenporter/gcal_sync/compare/refs/tags/7.0.0...refs/tags/7.0.1

Changelog: https://github.com/allenporter/gcal_sync/releases/tag/7.0.1
---
 .../python-modules/gcal-sync/default.nix           | 14 ++------------
 1 file changed, 2 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/gcal-sync/default.nix b/pkgs/development/python-modules/gcal-sync/default.nix
index dfb0d31a32c7..b1378dcb6586 100644
--- a/pkgs/development/python-modules/gcal-sync/default.nix
+++ b/pkgs/development/python-modules/gcal-sync/default.nix
@@ -3,7 +3,6 @@
   aiohttp,
   buildPythonPackage,
   fetchFromGitHub,
-  fetchpatch,
   freezegun,
   ical,
   pydantic,
@@ -16,7 +15,7 @@
 
 buildPythonPackage rec {
   pname = "gcal-sync";
-  version = "7.0.0";
+  version = "7.0.1";
   pyproject = true;
 
   disabled = pythonOlder "3.10";
@@ -25,18 +24,9 @@ buildPythonPackage rec {
     owner = "allenporter";
     repo = "gcal_sync";
     tag = version;
-    hash = "sha256-8VUXW6tIX43TV7UIxeforZIxAUqGY9uqpz6WGyH4d8E=";
+    hash = "sha256-MeXmVQ1NIlxccWM1fvmM8up+oOGEWKwC8GRx9NDxdyQ=";
   };
 
-  patches = [
-    (fetchpatch {
-      name = "ical-v9-compat.patch";
-      url = "https://github.com/allenporter/gcal_sync/commit/7ce4b4214568764c234bff179cf05f7e03e21c1b.patch";
-      hash = "sha256-OKFOl1uSCFECbZJe5/J+9oD3fpX/sRM1zPgJ+fmBqPg=";
-      excludes = [ "requirements_dev.txt" ];
-    })
-  ];
-
   build-system = [ setuptools ];
 
   dependencies = [
