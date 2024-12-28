From: "Quentin Boyer" <quentin+dev@familleboyer.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 48/65] djlint: 1.35.2 -> 1.36.4
Date: Sat, 28 Dec 2024 23:19:32 +0000
Message-ID: <368949.patch.113a737ffe63@nixpkgs.nixlore.dev>
In-Reply-To: <368949@nixpkgs.nixlore.dev>
References: <368949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368949/commits/113a737ffe638d625345c096b5a27004e76179a9
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Riverside-Healthcare/djlint/compare/refs/tags/v1.35.2...v1.36.4
---
 pkgs/by-name/dj/djlint/package.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/dj/djlint/package.nix b/pkgs/by-name/dj/djlint/package.nix
index 1013e4be617b..9581ba9bf9aa 100644
--- a/pkgs/by-name/dj/djlint/package.nix
+++ b/pkgs/by-name/dj/djlint/package.nix
@@ -6,18 +6,18 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "djlint";
-  version = "1.35.2";
+  version = "1.36.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Riverside-Healthcare";
     repo = "djlint";
-    rev = "refs/tags/v${version}";
-    hash = "sha256-KdIK6SgOQiNc13Nzg6MI38BdkBdEClnMn1RcWvngP+A=";
+    tag = "v${version}";
+    hash = "sha256-1DXBDVe8Ae8joJOYwwlBZB8MVubDPVhh+TiJBpL2u2M=";
   };
 
   build-system = with python3.pkgs; [
-    poetry-core
+    hatchling
   ];
 
   pythonRelaxDeps = [
@@ -29,8 +29,6 @@ python3.pkgs.buildPythonApplication rec {
     click
     colorama
     cssbeautifier
-    html-tag-names
-    html-void-elements
     jsbeautifier
     json5
     pathspec
@@ -47,6 +45,7 @@ python3.pkgs.buildPythonApplication rec {
     mainProgram = "djlint";
     homepage = "https://github.com/Riverside-Healthcare/djlint";
     license = lib.licenses.gpl3Only;
+    changelog = "https://github.com/djlint/djLint/blob/v${version}/CHANGELOG.md";
     maintainers = with lib.maintainers; [ traxys ];
   };
 }
