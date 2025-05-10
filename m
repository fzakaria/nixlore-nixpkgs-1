From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mycli: 1.29.2 -> 1.31.2
Date: Sat, 10 May 2025 00:27:26 +0000
Message-ID: <405732.patch.7c0fe96efa2e@nixpkgs.nixlore.dev>
In-Reply-To: <405732@nixpkgs.nixlore.dev>
References: <405732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405732/commits/7c0fe96efa2ea7540f0acd50616454cffb293eb2
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/dbcli/mycli/compare/refs/tags/v1.29.2...refs/tags/v1.31.2
---
 pkgs/by-name/my/mycli/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/my/mycli/package.nix b/pkgs/by-name/my/mycli/package.nix
index 3454dfec7dd3..c902ed3eaa64 100644
--- a/pkgs/by-name/my/mycli/package.nix
+++ b/pkgs/by-name/my/mycli/package.nix
@@ -7,17 +7,20 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "mycli";
-  version = "1.29.2";
+  version = "1.31.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "dbcli";
     repo = "mycli";
     tag = "v${version}";
-    hash = "sha256-d90HJszhnYDxFkvLmTkt/LZ6XctcBjgKBoMUD3m+Sdw=";
+    hash = "sha256-s5PzWrxG2z0sOyQIyACLkG7dau+MHYLtLNLig6UfuCs=";
   };
 
-  pythonRelaxDeps = [ "sqlparse" ];
+  pythonRelaxDeps = [
+    "sqlparse"
+    "click"
+  ];
 
   build-system = with python3Packages; [
     setuptools
