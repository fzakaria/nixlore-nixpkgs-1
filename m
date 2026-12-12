From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-backoff: 3.0.0 -> 3.1.0
Date: Sat, 12 Dec 2026 02:30:55 +0000
Message-ID: <601136.patch.1038af3d84f0@nixpkgs.nixlore.dev>
In-Reply-To: <601136@nixpkgs.nixlore.dev>
References: <601136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601136/commits/1038af3d84f06dc5bd7add72381594ed342b550c
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/python-backoff/backoff/compare/v3.0.0...v3.1.0

Changelog: https://github.com/python-backoff/backoff/blob/v3.1.0/CHANGELOG.md
---
 .../development/python-modules/python-backoff/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/python-backoff/default.nix b/pkgs/development/python-modules/python-backoff/default.nix
index 1f885be78edc..03c10e2b3cee 100644
--- a/pkgs/development/python-modules/python-backoff/default.nix
+++ b/pkgs/development/python-modules/python-backoff/default.nix
@@ -1,10 +1,10 @@
 {
+  anyio,
   buildPythonPackage,
   dirty-equals,
   fetchFromGitHub,
   hatchling,
   lib,
-  pytest-asyncio,
   pytestCheckHook,
   requests,
   responses,
@@ -12,14 +12,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "python-backoff";
-  version = "3.0.0";
+  version = "3.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "python-backoff";
     repo = "backoff";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-y/L27SVOktR1FemVrCgrY1s28t8OxZ7rKqOB7zz8TC8=";
+    hash = "sha256-49KkrwSk8AcBlmE7J2wN2PzH0nYbKsAYPy5xG0nCY60=";
   };
 
   build-system = [ hatchling ];
@@ -27,8 +27,8 @@ buildPythonPackage (finalAttrs: {
   pythonImportsCheck = [ "backoff" ];
 
   nativeCheckInputs = [
+    anyio
     dirty-equals
-    pytest-asyncio
     pytestCheckHook
     requests
     responses
