From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] forbidden: 12.6 -> 13.2
Date: Tue, 22 Apr 2025 00:06:09 +0000
Message-ID: <400696.patch.6d07fea2324e@nixpkgs.nixlore.dev>
In-Reply-To: <400696@nixpkgs.nixlore.dev>
References: <400696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400696/commits/6d07fea2324e8e464287f301161d968d3dacf62e
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ivan-sincek/forbidden/compare/refs/tags/v12.6...refs/tags/v13.2

Changelog: https://github.com/ivan-sincek/forbidden/releases/tag/v13.2
---
 pkgs/by-name/fo/forbidden/package.nix | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/fo/forbidden/package.nix b/pkgs/by-name/fo/forbidden/package.nix
index b5fea8aad7ed..89dce3735a03 100644
--- a/pkgs/by-name/fo/forbidden/package.nix
+++ b/pkgs/by-name/fo/forbidden/package.nix
@@ -1,24 +1,22 @@
 {
   lib,
-  fetchFromGitHub,
   python3,
+  fetchFromGitHub,
 }:
 
 python3.pkgs.buildPythonApplication rec {
   pname = "forbidden";
-  version = "12.6";
+  version = "13.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ivan-sincek";
     repo = "forbidden";
     tag = "v${version}";
-    hash = "sha256-KE2FHn0ocAna5ReRi9re/u8gdNVkCygSbSRj8gEudgI=";
+    hash = "sha256-DQ8zjiLTgBBoqp8AP5BYULz4KGnVEt8e7bkfYRGWvFw=";
   };
 
-  build-system = with python3.pkgs; [
-    setuptools
-  ];
+  build-system = with python3.pkgs; [ setuptools ];
 
   dependencies = with python3.pkgs; [
     alive-progress
@@ -29,18 +27,20 @@ python3.pkgs.buildPythonApplication rec {
     requests
     tabulate
     termcolor
+    bot-safe-agents
+    cryptography
   ];
 
   pythonImportsCheck = [
     "forbidden"
   ];
 
-  meta = with lib; {
+  meta = {
     description = "Tool to bypass 4xx HTTP response status code";
     homepage = "https://github.com/ivan-sincek/forbidden";
     changelog = "https://github.com/ivan-sincek/forbidden/releases/tag/v${version}";
-    license = licenses.mit;
-    maintainers = with maintainers; [ fab ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
     mainProgram = "forbidden";
   };
 }
