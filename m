From: "Alexander Sieg" <alex@xanderio.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mealie: 2.3.0 -> 2.6.0
Date: Sun, 16 Feb 2025 16:06:59 +0000
Message-ID: <382604.patch.1feaad04030d@nixpkgs.nixlore.dev>
In-Reply-To: <382604@nixpkgs.nixlore.dev>
References: <382604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382604/commits/1feaad04030d5dcd4ccad5376a95faf7ac4f87b9
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/mealie-recipes/mealie/releases/tag/v2.6.0

make mealie build
---
 .../me/mealie/0000_openai_1.63.0.patch        | 13 +++++++++++
 pkgs/by-name/me/mealie/package.nix            | 23 +++++++------------
 2 files changed, 21 insertions(+), 15 deletions(-)
 create mode 100644 pkgs/by-name/me/mealie/0000_openai_1.63.0.patch

diff --git a/pkgs/by-name/me/mealie/0000_openai_1.63.0.patch b/pkgs/by-name/me/mealie/0000_openai_1.63.0.patch
new file mode 100644
index 000000000000..3d6489dcf2d0
--- /dev/null
+++ b/pkgs/by-name/me/mealie/0000_openai_1.63.0.patch
@@ -0,0 +1,13 @@
+diff --git a/mealie/services/openai/openai.py b/mealie/services/openai/openai.py
+index 09c391d5..5d74d930 100644
+--- a/mealie/services/openai/openai.py
++++ b/mealie/services/openai/openai.py
+@@ -7,7 +7,7 @@ from pathlib import Path
+ from textwrap import dedent
+ 
+ from openai import NOT_GIVEN, AsyncOpenAI
+-from openai.resources.chat.completions import ChatCompletion
++from openai.types.chat import ChatCompletion
+ from pydantic import BaseModel, field_validator
+ 
+ from mealie.core.config import get_app_settings
diff --git a/pkgs/by-name/me/mealie/package.nix b/pkgs/by-name/me/mealie/package.nix
index 850b9caa0c61..20ebeef2a94b 100644
--- a/pkgs/by-name/me/mealie/package.nix
+++ b/pkgs/by-name/me/mealie/package.nix
@@ -10,12 +10,12 @@
 }:
 
 let
-  version = "2.3.0";
+  version = "2.6.0";
   src = fetchFromGitHub {
     owner = "mealie-recipes";
     repo = "mealie";
-    rev = "v${version}";
-    hash = "sha256-GN+uXyZCvDuFmQnXhn0mFans3bvvEw7Uq6V0OeCPEbE=";
+    tag = "v${version}";
+    hash = "sha256-txkHCQ/xTakPXXFki161jNOKwAH9p9z1hCNEEkbqQtM=";
   };
 
   frontend = callPackage (import ./mealie-frontend.nix src version) { };
@@ -55,6 +55,11 @@ pythonpkgs.buildPythonApplication rec {
 
   pythonRelaxDeps = true;
 
+  patches = [
+      # compatiblity with openai 1.63.0
+      ./0000_openai_1.63.0.patch
+  ];
+
   dependencies = with pythonpkgs; [
     aiofiles
     alembic
@@ -97,15 +102,6 @@ pythonpkgs.buildPythonApplication rec {
 
     substituteInPlace mealie/__init__.py \
       --replace-fail '__version__ = ' '__version__ = "v${version}" #'
-
-    substituteInPlace mealie/services/backups_v2/alchemy_exporter.py \
-      --replace-fail 'PROJECT_DIR = ' "PROJECT_DIR = Path('$out') #"
-
-    substituteInPlace mealie/db/init_db.py \
-      --replace-fail 'PROJECT_DIR = ' "PROJECT_DIR = Path('$out') #"
-
-    substituteInPlace mealie/services/backups_v2/alchemy_exporter.py \
-      --replace-fail '"script_location", path.join(PROJECT_DIR, "alembic")' '"script_location", "${src}/alembic"'
   '';
 
   postInstall =
@@ -122,9 +118,6 @@ pythonpkgs.buildPythonApplication rec {
       mkdir -p $out/bin $out/libexec
       rm -f $out/bin/*
 
-      substitute ${src}/alembic.ini $out/alembic.ini \
-        --replace-fail 'script_location = alembic' 'script_location = ${src}/alembic'
-
       makeWrapper ${start_script} $out/bin/mealie \
         --set PYTHONPATH "$out/${python.sitePackages}:${pythonpkgs.makePythonPath dependencies}" \
         --set LD_LIBRARY_PATH "${crfpp}/lib" \
