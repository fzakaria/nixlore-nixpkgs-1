From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] memray: 1.13.4 -> 1.14.0
Date: Thu, 12 Sep 2024 07:21:21 +0000
Message-ID: <341329.patch.f531fe26256b@nixpkgs.nixlore.dev>
In-Reply-To: <341329@nixpkgs.nixlore.dev>
References: <341329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341329/commits/f531fe26256b2ef392502f9ba6a27d9f253fc45a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/bloomberg/memray/compare/refs/tags/v1.13.4...v1.14.0

Changelog: https://github.com/bloomberg/memray/releases/tag/v1.14.0
---
 pkgs/development/tools/memray/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/memray/default.nix b/pkgs/development/tools/memray/default.nix
index 8dabb8a23969..cfe12b41d3aa 100644
--- a/pkgs/development/tools/memray/default.nix
+++ b/pkgs/development/tools/memray/default.nix
@@ -10,14 +10,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "memray";
-  version = "1.13.4";
+  version = "1.14.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "bloomberg";
     repo = "memray";
     rev = "refs/tags/v${version}";
-    hash = "sha256-8ztnXNdsthoMvooWoJLKrB9yGHjkYhQ2jiwF3KujAnw=";
+    hash = "sha256-U9JR60rSxPYXbZaKR7vVNhGT78AXnqcoqvVC6/1OW/E=";
   };
 
   build-system = with python3Packages; [
@@ -44,8 +44,9 @@ python3Packages.buildPythonApplication rec {
     with python3Packages;
     [
       ipython
-      pytestCheckHook
       pytest-cov # fix Unknown pytest.mark.no_cover
+      pytest-textual-snapshot
+      pytestCheckHook
     ]
     ++ lib.optionals (pythonOlder "3.12") [ greenlet ];
 
