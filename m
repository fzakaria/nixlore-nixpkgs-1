From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] angr-management: 9.2.130 -> 9.2.147
Date: Sat, 30 Nov 2024 05:46:10 +0000
Message-ID: <360310.patch.f3a69bae1ad3@nixpkgs.nixlore.dev>
In-Reply-To: <360310@nixpkgs.nixlore.dev>
References: <360310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360310/commits/f3a69bae1ad31203c2e6491ed9b4a0afa8048e53
X-GitHub-Login: spencerpogo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/angr/angr-management/compare/refs/tags/v9.2.130...v9.2.147

Changelog: https://github.com/angr/angr-management/releases/tag/v9.2.147
---
 pkgs/by-name/an/angr-management/package.nix | 34 ++++++++++++---------
 1 file changed, 19 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/an/angr-management/package.nix b/pkgs/by-name/an/angr-management/package.nix
index a6d2d6131b12..f1562a2137f0 100644
--- a/pkgs/by-name/an/angr-management/package.nix
+++ b/pkgs/by-name/an/angr-management/package.nix
@@ -1,21 +1,23 @@
 {
   lib,
-  python3,
   fetchFromGitHub,
+  python3,
 }:
 
 python3.pkgs.buildPythonApplication rec {
   pname = "angr-management";
-  version = "9.2.137";
+  version = "9.2.147";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "angr";
     repo = "angr-management";
-    rev = "v${version}";
-    hash = "sha256-2ZKCTgQUcCSmg1/tm8n+3IfDw6Eey4reYgyWYlc7+4w=";
+    tag = "v${version}";
+    hash = "sha256-WPnrLgYae8rRwdhciGrc+z+OjYtkGFslODmBZx+3KPU=";
   };
 
+  pythonRelaxDeps = [ "binsync" ];
+
   build-system = with python3.pkgs; [ setuptools ];
 
   dependencies =
@@ -23,30 +25,31 @@ python3.pkgs.buildPythonApplication rec {
     (
       [
         # requirements from setup.cfg
+        angr
+        bidict
+        binsync
+        ipython
+        pyqodeng-angr
         pyside6
         pyside6-qtads
         qtawesome
         qtpy
-        angr
-        bidict
-        ipython
-        pyqodeng
         requests
-        tomlkit
-        thefuzz
-        binsync
         rpyc
+        thefuzz
+        tomlkit
         # requirements from setup.cfg -- vendorized qtconsole package
-        traitlets
-        jupyter-core
+        ipykernel
         jupyter-client
+        jupyter-core
+        packaging
         pygments
-        ipykernel
         pyzmq
-        packaging
+        traitlets
       ]
       ++ angr.optional-dependencies.AngrDB
       ++ requests.optional-dependencies.socks
+      ++ thefuzz.optional-dependencies.speedup
     );
 
   pythonImportsCheck = [ "angrmanagement" ];
@@ -54,6 +57,7 @@ python3.pkgs.buildPythonApplication rec {
   meta = {
     description = "The official angr GUI";
     homepage = "https://github.com/angr/angr-management";
+    changelog = "https://github.com/angr/angr-management/releases/tag/${src.tag}";
     license = lib.licenses.bsd2;
     maintainers = with lib.maintainers; [ scoder12 ];
     mainProgram = "angr-management";
