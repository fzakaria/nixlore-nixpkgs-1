From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] paperless-ngx: re-add xdist
Date: Fri, 13 Dec 2024 16:52:57 +0000
Message-ID: <364966.patch.c32617fd88fc@nixpkgs.nixlore.dev>
In-Reply-To: <364966@nixpkgs.nixlore.dev>
References: <364966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364966/commits/c32617fd88fce776fa2331f34fceda79e40011f7
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without it the tests run in ~12 1/2 minutes. With it and max 8 cores
they only take 2 1/2 minutes but sometimes fail. Lets max at 4 which
takes 3 1/2 minutes. Upstream maxes at 16 by default which doesn't work for us.
---
 pkgs/by-name/pa/paperless-ngx/package.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pa/paperless-ngx/package.nix b/pkgs/by-name/pa/paperless-ngx/package.nix
index 3fcf619c7921..4005d852a895 100644
--- a/pkgs/by-name/pa/paperless-ngx/package.nix
+++ b/pkgs/by-name/pa/paperless-ngx/package.nix
@@ -161,9 +161,12 @@ python.pkgs.buildPythonApplication rec {
   ];
 
   postPatch = ''
-    # pytest-xdist makes the tests flaky
+    # pytest-xdist with to many threads makes the tests flaky
+    if (( $NIX_BUILD_CORES > 4)); then
+      NIX_BUILD_CORES=4
+    fi
     substituteInPlace src/setup.cfg \
-      --replace-fail "--numprocesses auto --maxprocesses=16" ""
+      --replace-fail "--numprocesses auto --maxprocesses=16" "--numprocesses $NIX_BUILD_CORES"
   '';
 
   nativeBuildInputs = [
@@ -277,9 +280,13 @@ python.pkgs.buildPythonApplication rec {
     pytest-httpx
     pytest-mock
     pytest-rerunfailures
+    pytest-xdist
     pytestCheckHook
   ];
 
+  # manually managed in postPatch
+  dontUsePytestXdist = false;
+
   pytestFlagsArray = [
     "src"
   ];
