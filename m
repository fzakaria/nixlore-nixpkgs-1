From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] nixpkgs-review: 3.0.1 -> 3.1.0
Date: Fri, 13 Jun 2025 16:57:55 +0000
Message-ID: <416490.patch.200ad091fe54@nixpkgs.nixlore.dev>
In-Reply-To: <416490@nixpkgs.nixlore.dev>
References: <416490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416490/commits/200ad091fe5436c836df3e661bef471fd75fb02d
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Mic92/nixpkgs-review/compare/refs/tags/3.0.1...3.1.0

Changelog: https://github.com/Mic92/nixpkgs-review/releases/tag/3.1.0
(cherry picked from commit d396cc654d1bb1625037a74f16c2a4e08e35df06)
---
 pkgs/by-name/ni/nixpkgs-review/package.nix | 15 +++++++--------
 1 file changed, 7 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ni/nixpkgs-review/package.nix b/pkgs/by-name/ni/nixpkgs-review/package.nix
index 155251f82dc0..844cfa398b92 100644
--- a/pkgs/by-name/ni/nixpkgs-review/package.nix
+++ b/pkgs/by-name/ni/nixpkgs-review/package.nix
@@ -18,14 +18,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "nixpkgs-review";
-  version = "3.0.1";
+  version = "3.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Mic92";
     repo = "nixpkgs-review";
     tag = version;
-    hash = "sha256-G47bfu3IVsKx5Yhfe6H6w5qRcxF2sjd48xVGSeljv/I=";
+    hash = "sha256-yqHqtH4NhNL+JsqN/QXWPlW/28I4kaFvjwxx819zZkw=";
   };
 
   build-system = [
@@ -44,6 +44,11 @@ python3Packages.buildPythonApplication rec {
       python3Packages.argcomplete
     ];
 
+  nativeCheckInputs = [
+    versionCheckHook
+  ];
+  versionCheckProgramArg = [ "--version" ];
+
   makeWrapperArgs =
     let
       binPath =
@@ -70,12 +75,6 @@ python3Packages.buildPythonApplication rec {
     done
   '';
 
-  doInstallCheck = true;
-  nativeInstallCheckInputs = [
-    versionCheckHook
-  ];
-  versionCheckProgramArg = [ "--version" ];
-
   meta = {
     changelog = "https://github.com/Mic92/nixpkgs-review/releases/tag/${version}";
     description = "Review pull-requests on https://github.com/NixOS/nixpkgs";
