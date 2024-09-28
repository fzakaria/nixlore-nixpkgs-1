From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixpkgs-review: use python3Packages instead of python3.pkgs to fix splicing
Date: Sat, 28 Sep 2024 17:54:40 +0000
Message-ID: <345147.patch.7a96b48e2aa4@nixpkgs.nixlore.dev>
In-Reply-To: <345147@nixpkgs.nixlore.dev>
References: <345147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345147/commits/7a96b48e2aa4f3a9fc7f17dec9d28e994f5b4d30
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../package-management/nixpkgs-review/default.nix      | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/package-management/nixpkgs-review/default.nix b/pkgs/tools/package-management/nixpkgs-review/default.nix
index 3923fbb4449d..895b4300ac45 100644
--- a/pkgs/tools/package-management/nixpkgs-review/default.nix
+++ b/pkgs/tools/package-management/nixpkgs-review/default.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  python3,
+  python3Packages,
   fetchFromGitHub,
 
   installShellFiles,
@@ -15,7 +15,7 @@
   withNom ? false,
 }:
 
-python3.pkgs.buildPythonApplication rec {
+python3Packages.buildPythonApplication rec {
   pname = "nixpkgs-review";
   version = "2.10.5";
   pyproject = true;
@@ -28,11 +28,11 @@ python3.pkgs.buildPythonApplication rec {
   };
 
   build-system = [
-    python3.pkgs.setuptools
+    python3Packages.setuptools
   ];
 
   dependencies = lib.optionals withAutocomplete [
-    python3.pkgs.argcomplete
+    python3Packages.argcomplete
   ];
 
   nativeBuildInputs =
@@ -40,7 +40,7 @@ python3.pkgs.buildPythonApplication rec {
       installShellFiles
     ]
     ++ lib.optionals withAutocomplete [
-      python3.pkgs.argcomplete
+      python3Packages.argcomplete
     ];
 
   makeWrapperArgs =
