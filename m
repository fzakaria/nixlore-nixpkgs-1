From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.starlette-admin: 0.14.1 -> 0.15.0
Date: Thu, 22 May 2025 00:28:18 +0000
Message-ID: <409588.patch.60e131c86b44@nixpkgs.nixlore.dev>
In-Reply-To: <409588@nixpkgs.nixlore.dev>
References: <409588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409588/commits/60e131c86b442453d10d26f61029785560a81fea
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/jowilf/starlette-admin/blob/0.15.0/CHANGELOG.md
---
 .../starlette-admin/default.nix               | 36 ++++---------------
 1 file changed, 6 insertions(+), 30 deletions(-)

diff --git a/pkgs/development/python-modules/starlette-admin/default.nix b/pkgs/development/python-modules/starlette-admin/default.nix
index 5ff77b3a6488..46c0825ce59b 100644
--- a/pkgs/development/python-modules/starlette-admin/default.nix
+++ b/pkgs/development/python-modules/starlette-admin/default.nix
@@ -32,42 +32,16 @@
 
 buildPythonPackage rec {
   pname = "starlette-admin";
-  version = "0.14.1";
+  version = "0.15.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jowilf";
     repo = "starlette-admin";
-    rev = version;
-    hash = "sha256-DoYD8Hc5pd68+BhASw3mwwCdhu0vYHiELjVmVwU8FHs=";
+    tag = version;
+    hash = "sha256-R9ZRrJaBp1joT3DtymvS+Ac0MzEUFYFovgxMW0njsT0=";
   };
 
-  # recreates https://github.com/jowilf/starlette-admin/pull/630 which cannot be cherry-picked
-  postPatch = ''
-    test_files_to_fix=(
-      tests/mongoengine/test_auth.py
-      tests/odmantic/test_async_engine.py
-      tests/odmantic/test_auth.py
-      tests/odmantic/test_sync_engine.py
-      tests/sqla/test_async_engine.py
-      tests/sqla/test_auth.py
-      tests/sqla/test_multiple_pks.py
-      tests/sqla/test_sqla_and_pydantic.py
-      tests/sqla/test_sqla_utils.py
-      tests/sqla/test_sqlmodel.py
-      tests/sqla/test_sync_engine.py
-      tests/sqla/test_view_serialization.py
-      tests/test_auth.py
-    )
-    substituteInPlace "''${test_files_to_fix[@]}" \
-      --replace-fail  \
-        'from httpx import AsyncClient'  \
-        'from httpx import AsyncClient, ASGITransport' \
-      --replace-fail \
-        'AsyncClient(app=app,'  \
-        'AsyncClient(transport=ASGITransport(app=app),'
-  '';
-
   build-system = [ hatchling ];
 
   dependencies = [
@@ -122,6 +96,8 @@ buildPythonPackage rec {
     [
       # odmantic is not packaged
       "tests/odmantic"
+      # beanie is not packaged
+      "tests/beanie"
       # needs mongodb running on port 27017
       "tests/mongoengine"
     ]
@@ -146,7 +122,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Fast, beautiful and extensible administrative interface framework for Starlette & FastApi applications";
     homepage = "https://github.com/jowilf/starlette-admin";
-    changelog = "https://github.com/jowilf/starlette-admin/blob/${src.rev}/CHANGELOG.md";
+    changelog = "https://github.com/jowilf/starlette-admin/blob/${src.tag}/CHANGELOG.md";
     license = licenses.mit;
     maintainers = with maintainers; [ pbsds ];
   };
