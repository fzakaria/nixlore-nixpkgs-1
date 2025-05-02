From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python313Packages.reflex: 0.7.8 -> 0.7.9
Date: Fri, 02 May 2025 00:00:10 +0000
Message-ID: <403493.patch.ce5128c0e439@nixpkgs.nixlore.dev>
In-Reply-To: <403493@nixpkgs.nixlore.dev>
References: <403493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403493/commits/ce5128c0e439b6318022c3123e36707042d326ed
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/reflex-dev/reflex/releases/tag/v0.7.9
---
 .../python-modules/reflex/default.nix         | 32 ++++---------------
 1 file changed, 7 insertions(+), 25 deletions(-)

diff --git a/pkgs/development/python-modules/reflex/default.nix b/pkgs/development/python-modules/reflex/default.nix
index 346630fcb367..fb84425268cf 100644
--- a/pkgs/development/python-modules/reflex/default.nix
+++ b/pkgs/development/python-modules/reflex/default.nix
@@ -5,17 +5,13 @@
   alembic,
   attrs,
   build,
-  charset-normalizer,
   ruff,
   dill,
-  distro,
   fastapi,
   granian,
-  gunicorn,
   hatchling,
   httpx,
   jinja2,
-  lazy-loader,
   numpy,
   packaging,
   pandas,
@@ -29,7 +25,6 @@
   pytest-mock,
   python-dotenv,
   pytestCheckHook,
-  python-engineio,
   python-multipart,
   python-socketio,
   redis,
@@ -37,28 +32,25 @@
   rich,
   sqlmodel,
   starlette-admin,
-  tomlkit,
-  twine,
   typer,
   typing-extensions,
   unzip,
   uvicorn,
   versionCheckHook,
-  wheel,
   wrapt,
   writableTmpDirAsHomeHook,
 }:
 
 buildPythonPackage rec {
   pname = "reflex";
-  version = "0.7.8";
+  version = "0.7.9";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "reflex-dev";
     repo = "reflex";
     tag = "v${version}";
-    hash = "sha256-/Kf1V1goGaoYarhJ9wlZ2lf6e3BUH/F7UJqoPEnMnk0=";
+    hash = "sha256-xY1A618BUciWbHtCPUVPZz/41PBVId4qI6WlCFOdoT8=";
   };
 
   # 'rich' is also somehow checked when building the wheel,
@@ -70,7 +62,6 @@ buildPythonPackage rec {
     "rich"
     # preventative
     "fastapi"
-    "gunicorn"
   ];
 
   build-system = [ hatchling ];
@@ -78,35 +69,24 @@ buildPythonPackage rec {
   dependencies = [
     alembic
     build # used in custom_components/custom_components.py
-    charset-normalizer
-    ruff
-    dill
-    distro
+    dill # used in state.py
     fastapi
     granian
     granian.optional-dependencies.reload
-    gunicorn
     httpx
     jinja2
-    lazy-loader
-    packaging
+    packaging # used in utils/prerequisites.py
     platformdirs
     psutil
     pydantic
-    python-engineio
     python-multipart
     python-socketio
     redis
     reflex-hosting-cli
     rich
     sqlmodel
-    starlette-admin
-    tomlkit
-    twine # used in custom_components/custom_components.py
-    typer
+    typer # optional dep
     typing-extensions
-    uvicorn
-    wheel
     wrapt
   ];
 
@@ -123,6 +103,8 @@ buildPythonPackage rec {
     pandas
     pillow
     unzip
+    uvicorn
+    starlette-admin
     writableTmpDirAsHomeHook
     versionCheckHook
   ];
