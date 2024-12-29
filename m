From: "tea" <tea@teatwig.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] cve-bin-tool: 3.3 -> 3.4
Date: Sun, 29 Dec 2024 17:17:28 +0000
Message-ID: <369188.patch.df40f1586706@nixpkgs.nixlore.dev>
In-Reply-To: <369188@nixpkgs.nixlore.dev>
References: <369188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369188/commits/df40f158670694e3d151de00ade873bcb61d16db
X-GitHub-Login: teatwig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/cve-bin-tool/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/security/cve-bin-tool/default.nix b/pkgs/tools/security/cve-bin-tool/default.nix
index 444b5e435fec..f1fc351814a5 100644
--- a/pkgs/tools/security/cve-bin-tool/default.nix
+++ b/pkgs/tools/security/cve-bin-tool/default.nix
@@ -14,6 +14,7 @@
   jinja2,
   jsonschema,
   lib4sbom,
+  lib4vex,
   packageurl-python,
   packaging,
   plotly,
@@ -34,14 +35,14 @@
 
 buildPythonApplication rec {
   pname = "cve-bin-tool";
-  version = "3.3";
+  version = "3.4";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "intel";
     repo = "cve-bin-tool";
     tag = "v${version}";
-    hash = "sha256-A5w4U5EDX+UZWNMuz8GTOcubo8N2KfDlVV0aRNsO8/E=";
+    hash = "sha256-pv8XjKjZBUw5FmmUn1dakGeS1uw2xzF3wSIZOYQ2/3c=";
   };
 
   # Wants to open a sqlite database, access the internet, etc
@@ -60,6 +61,7 @@ buildPythonApplication rec {
     jinja2
     jsonschema
     lib4sbom
+    lib4vex
     packageurl-python
     packaging
     plotly
@@ -88,6 +90,7 @@ buildPythonApplication rec {
   meta = with lib; {
     description = "CVE Binary Checker Tool";
     homepage = "https://github.com/intel/cve-bin-tool";
+    changelog = "https://github.com/intel/cve-bin-tool/releases/tag/${src.tag}";
     license = licenses.gpl3Plus;
     maintainers = [ ];
   };
