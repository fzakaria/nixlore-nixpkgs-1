From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] forbidden: refactor
Date: Tue, 22 Apr 2025 00:06:11 +0000
Message-ID: <400696.patch.30d98e60da1f@nixpkgs.nixlore.dev>
In-Reply-To: <400696@nixpkgs.nixlore.dev>
References: <400696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400696/commits/30d98e60da1f5359da530f42a75b55b56c425ec6
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/forbidden/package.nix | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/fo/forbidden/package.nix b/pkgs/by-name/fo/forbidden/package.nix
index 89dce3735a03..5f3b25083c25 100644
--- a/pkgs/by-name/fo/forbidden/package.nix
+++ b/pkgs/by-name/fo/forbidden/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
-  python3,
   fetchFromGitHub,
+  python3,
 }:
 
 python3.pkgs.buildPythonApplication rec {
@@ -20,25 +20,26 @@ python3.pkgs.buildPythonApplication rec {
 
   dependencies = with python3.pkgs; [
     alive-progress
+    bot-safe-agents
     colorama
+    cryptography
     pycurl
     pyjwt
     regex
     requests
     tabulate
     termcolor
-    bot-safe-agents
-    cryptography
   ];
 
-  pythonImportsCheck = [
-    "forbidden"
-  ];
+  # Project has no tests
+  doCheck = false;
+
+  pythonImportsCheck = [ "forbidden" ];
 
   meta = {
     description = "Tool to bypass 4xx HTTP response status code";
     homepage = "https://github.com/ivan-sincek/forbidden";
-    changelog = "https://github.com/ivan-sincek/forbidden/releases/tag/v${version}";
+    changelog = "https://github.com/ivan-sincek/forbidden/releases/tag/${src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
     mainProgram = "forbidden";
