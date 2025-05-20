From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] deepsecrets: refactor
Date: Tue, 20 May 2025 06:41:05 +0000
Message-ID: <408966.patch.f9147b2b0411@nixpkgs.nixlore.dev>
In-Reply-To: <408966@nixpkgs.nixlore.dev>
References: <408966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408966/commits/f9147b2b041130cb47ef110a44952a6442f25f2b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 51f6d18c054780f0f4b5efd0291bbc084066b5be)
---
 pkgs/tools/security/deepsecrets/default.nix | 16 +++++-----------
 1 file changed, 5 insertions(+), 11 deletions(-)

diff --git a/pkgs/tools/security/deepsecrets/default.nix b/pkgs/tools/security/deepsecrets/default.nix
index 1238d51b23bc..d0a7813e2eba 100644
--- a/pkgs/tools/security/deepsecrets/default.nix
+++ b/pkgs/tools/security/deepsecrets/default.nix
@@ -22,9 +22,7 @@ python3.pkgs.buildPythonApplication rec {
     "mmh3"
   ];
 
-  build-system = with python3.pkgs; [
-    poetry-core
-  ];
+  build-system = with python3.pkgs; [ poetry-core ];
 
   dependencies = with python3.pkgs; [
     dotwiz
@@ -36,13 +34,7 @@ python3.pkgs.buildPythonApplication rec {
     regex
   ];
 
-  pythonImportsCheck = [
-    "deepsecrets"
-  ];
-
-  nativeCheckInputs = with python3.pkgs; [
-    pytestCheckHook
-  ];
+  nativeCheckInputs = with python3.pkgs; [ pytestCheckHook ];
 
   disabledTests = [
     # assumes package is built in /app (docker?), and not /build/${src.name} (nix sandbox)
@@ -51,12 +43,14 @@ python3.pkgs.buildPythonApplication rec {
     "test_basic_info"
   ];
 
+  pythonImportsCheck = [ "deepsecrets" ];
+
   meta = {
     description = "Secrets scanner that understands code";
-    mainProgram = "deepsecrets";
     homepage = "https://github.com/avito-tech/deepsecrets";
     changelog = "https://github.com/avito-tech/deepsecrets/releases/tag/v${version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "deepsecrets";
   };
 }
