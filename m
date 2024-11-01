From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] baddns: 1.1.869 -> 1.3.3
Date: Fri, 01 Nov 2024 20:16:19 +0000
Message-ID: <352973.patch.17ab0e70bb01@nixpkgs.nixlore.dev>
In-Reply-To: <352973@nixpkgs.nixlore.dev>
References: <352973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352973/commits/17ab0e70bb01dcdb445fdec7feaf26d4e3e1b06b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/blacklanternsecurity/baddns/compare/refs/tags/v1.1.869...v1.3.3

Changelog: https://github.com/blacklanternsecurity/baddns/releases/tag/v1.3.3
---
 pkgs/by-name/ba/baddns/package.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ba/baddns/package.nix b/pkgs/by-name/ba/baddns/package.nix
index 77003ba502e2..a2a03370fe81 100644
--- a/pkgs/by-name/ba/baddns/package.nix
+++ b/pkgs/by-name/ba/baddns/package.nix
@@ -7,14 +7,14 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "baddns";
-  version = "1.1.869";
+  version = "1.3.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "blacklanternsecurity";
     repo = "baddns";
     rev = "refs/tags/v${version}";
-    hash = "sha256-BoRR7duvkXjI8vVP59IOACuIV7NmQe1loMEUgPfsdNw=";
+    hash = "sha256-pF7HYl1l+TSahJHuyVBZtYeET6wPCiSi+Yi7Rg46T44=";
   };
 
   pythonRelaxDeps = true;
@@ -48,7 +48,13 @@ python3.pkgs.buildPythonApplication rec {
 
   disabledTests = [
     # Tests require network access
+    "test_cli_cname_http"
+    "test_cli_direct"
     "test_cli_validation_customnameservers_valid"
+    "test_cname_http_bigcartel_match"
+    "test_cname_whois_unregistered_baddata"
+    "test_cname_whois_unregistered_match"
+    "test_cname_whois_unregistered_missingdata"
     "test_modules_customnameservers"
     "test_references_cname_css"
     "test_references_cname_js"
@@ -57,6 +63,7 @@ python3.pkgs.buildPythonApplication rec {
   meta = {
     description = "Tool to check subdomains for subdomain takeovers and other DNS issues";
     homepage = "https://github.com/blacklanternsecurity/baddns/";
+    changelog = "https://github.com/blacklanternsecurity/baddns/releases/tag/v${version}";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ fab ];
     mainProgram = "baddns";
