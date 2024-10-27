From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] immich-machine-learning: clean up dependencies
Date: Sun, 27 Oct 2024 17:31:22 +0000
Message-ID: <351712.patch.c2488054647f@nixpkgs.nixlore.dev>
In-Reply-To: <351712@nixpkgs.nixlore.dev>
References: <351712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351712/commits/c2488054647f390bf52266fd8f8dec15d42fcaf8
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/im/immich-machine-learning/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/im/immich-machine-learning/package.nix b/pkgs/by-name/im/immich-machine-learning/package.nix
index 1029055a3b0f..53842090fb5a 100644
--- a/pkgs/by-name/im/immich-machine-learning/package.nix
+++ b/pkgs/by-name/im/immich-machine-learning/package.nix
@@ -25,9 +25,12 @@ python.pkgs.buildPythonApplication rec {
 
   pythonRelaxDeps = [
     "pydantic-settings"
+  ];
+
+  pythonRemoveDeps = [
+    # https://github.com/immich-app/immich/pull/13762
     "setuptools"
   ];
-  pythonRemoveDeps = [ "opencv-python-headless" ];
 
   build-system = with python.pkgs; [
     poetry-core
@@ -38,7 +41,7 @@ python.pkgs.buildPythonApplication rec {
     with python.pkgs;
     [
       insightface
-      opencv4
+      opencv-python-headless
       pillow
       fastapi
       uvicorn
@@ -47,7 +50,6 @@ python.pkgs.buildPythonApplication rec {
       aiocache
       rich
       ftfy
-      setuptools
       python-multipart
       orjson
       gunicorn
