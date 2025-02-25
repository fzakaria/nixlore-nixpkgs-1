From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.starlette-admin: fix build
Date: Tue, 25 Feb 2025 21:28:26 +0000
Message-ID: <385098.patch.d21302ff20aa@nixpkgs.nixlore.dev>
In-Reply-To: <385098@nixpkgs.nixlore.dev>
References: <385098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385098/commits/d21302ff20aadaa18e0f6d0cdc75b102d22ffdaf
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../starlette-admin/default.nix               | 26 +++++++++++++++++++
 1 file changed, 26 insertions(+)

diff --git a/pkgs/development/python-modules/starlette-admin/default.nix b/pkgs/development/python-modules/starlette-admin/default.nix
index a60768ef4220..5ff77b3a6488 100644
--- a/pkgs/development/python-modules/starlette-admin/default.nix
+++ b/pkgs/development/python-modules/starlette-admin/default.nix
@@ -42,6 +42,32 @@ buildPythonPackage rec {
     hash = "sha256-DoYD8Hc5pd68+BhASw3mwwCdhu0vYHiELjVmVwU8FHs=";
   };
 
+  # recreates https://github.com/jowilf/starlette-admin/pull/630 which cannot be cherry-picked
+  postPatch = ''
+    test_files_to_fix=(
+      tests/mongoengine/test_auth.py
+      tests/odmantic/test_async_engine.py
+      tests/odmantic/test_auth.py
+      tests/odmantic/test_sync_engine.py
+      tests/sqla/test_async_engine.py
+      tests/sqla/test_auth.py
+      tests/sqla/test_multiple_pks.py
+      tests/sqla/test_sqla_and_pydantic.py
+      tests/sqla/test_sqla_utils.py
+      tests/sqla/test_sqlmodel.py
+      tests/sqla/test_sync_engine.py
+      tests/sqla/test_view_serialization.py
+      tests/test_auth.py
+    )
+    substituteInPlace "''${test_files_to_fix[@]}" \
+      --replace-fail  \
+        'from httpx import AsyncClient'  \
+        'from httpx import AsyncClient, ASGITransport' \
+      --replace-fail \
+        'AsyncClient(app=app,'  \
+        'AsyncClient(transport=ASGITransport(app=app),'
+  '';
+
   build-system = [ hatchling ];
 
   dependencies = [
