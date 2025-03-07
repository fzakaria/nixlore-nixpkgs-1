From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tunnelgraf: 0.7.2 -> 1.0.6
Date: Fri, 07 Mar 2025 22:47:39 +0000
Message-ID: <388068.patch.f00bd45d70d7@nixpkgs.nixlore.dev>
In-Reply-To: <388068@nixpkgs.nixlore.dev>
References: <388068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388068/commits/f00bd45d70d7837f5e82db753aa7109b6efc2f09
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/denniswalker/tunnelgraf/compare/refs/tags/v0.7.2...v1.0.6

Changelog: https://github.com/denniswalker/tunnelgraf/releases/tag/v1.0.6
---
 pkgs/by-name/tu/tunnelgraf/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tu/tunnelgraf/package.nix b/pkgs/by-name/tu/tunnelgraf/package.nix
index 93ddcde792af..bff78ab58d49 100644
--- a/pkgs/by-name/tu/tunnelgraf/package.nix
+++ b/pkgs/by-name/tu/tunnelgraf/package.nix
@@ -6,19 +6,21 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "tunnelgraf";
-  version = "0.7.2";
+  version = "1.0.6";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "denniswalker";
     repo = "tunnelgraf";
     tag = "v${version}";
-    hash = "sha256-pwHP9eAf2S08ucUawxrQvzMBJNITxbddoLzEoSNUdao=";
+    hash = "sha256-6t/rUdz0RyxWxZM0QO1ynRTNQq4GZMIAxMYBB2lfA54=";
   };
 
   pythonRelaxDeps = [
     "click"
+    "deepmerge"
     "paramiko"
+    "psutil"
     "pydantic"
   ];
 
@@ -28,10 +30,12 @@ python3.pkgs.buildPythonApplication rec {
     click
     deepmerge
     paramiko
+    psutil
     pydantic
     python-hosts
     pyyaml
     sshtunnel
+    wcwidth
   ];
 
   # Project has no tests
