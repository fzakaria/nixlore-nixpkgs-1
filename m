From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pytest-mockito: 0.0.6.post1 -> 0.0.7
Date: Sat, 12 Dec 2026 02:57:02 +0000
Message-ID: <601144.patch.dcf1156718e4@nixpkgs.nixlore.dev>
In-Reply-To: <601144@nixpkgs.nixlore.dev>
References: <601144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601144/commits/dcf1156718e497b8caedd8dffb9b44aac250a50b
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/kaste/pytest-mockito/compare/0.0.6.post1...0.0.7
---
 .../python-modules/pytest-mockito/default.nix          | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/pytest-mockito/default.nix b/pkgs/development/python-modules/pytest-mockito/default.nix
index 8874b3705ba2..e9fdc2c81f2c 100644
--- a/pkgs/development/python-modules/pytest-mockito/default.nix
+++ b/pkgs/development/python-modules/pytest-mockito/default.nix
@@ -9,16 +9,16 @@
   pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "pytest-mockito";
-  version = "0.0.6.post1";
+  version = "0.0.7";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "kaste";
     repo = "pytest-mockito";
-    rev = version;
-    hash = "sha256-zlErrgVeeVNojZfYYACRx/4sDWaub7EN1bCr4IhtMPg=";
+    rev = finalAttrs.version;
+    hash = "sha256-1kACjJzr8s72OvfNU65M2SqT3Y4qVWIGlpm9/n/mOiU=";
   };
 
   build-system = [
@@ -40,4 +40,4 @@ buildPythonPackage rec {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ dotlambda ];
   };
-}
+})
