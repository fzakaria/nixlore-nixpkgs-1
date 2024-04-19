From: "Eli Flanagan" <lull@sent.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nginx, libmodsecurity: update metadata to owasp-modsecurity
Date: Fri, 19 Apr 2024 14:00:15 +0000
Message-ID: <305313.patch.c6fb097e9431@nixpkgs.nixlore.dev>
In-Reply-To: <305313@nixpkgs.nixlore.dev>
References: <305313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305313/commits/c6fb097e94316805c0d24e8977f72b7449510b64
X-GitHub-Login: eflanagan0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This ensures these packages rely upon the correct upstream maintainer. See 628dcc7692a1 for more context
---
 pkgs/servers/http/nginx/modules.nix            | 4 ++--
 pkgs/tools/security/libmodsecurity/default.nix | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/servers/http/nginx/modules.nix b/pkgs/servers/http/nginx/modules.nix
index 4d8a1daa81cb..c9475489c855 100644
--- a/pkgs/servers/http/nginx/modules.nix
+++ b/pkgs/servers/http/nginx/modules.nix
@@ -432,7 +432,7 @@ let self = {
     name = "modsecurity";
     src = fetchFromGitHub {
       name = "modsecurity-nginx";
-      owner = "SpiderLabs";
+      owner = "owasp-modsecurity";
       repo = "ModSecurity-nginx";
       rev = "v1.0.3";
       sha256 = "sha256-xp0/eqi5PJlzb9NaUbNnzEqNcxDPyjyNwZOwmlv1+ag=";
@@ -443,7 +443,7 @@ let self = {
 
     meta = with lib; {
       description = "Open source, cross platform web application firewall (WAF)";
-      homepage = "https://github.com/SpiderLabs/ModSecurity";
+      homepage = "https://github.com/owasp-modsecurity/ModSecurity";
       license = with licenses; [ asl20 ];
       maintainers = with maintainers; [ ];
     };
diff --git a/pkgs/tools/security/libmodsecurity/default.nix b/pkgs/tools/security/libmodsecurity/default.nix
index 61669836f792..f2abaaf7d8a7 100644
--- a/pkgs/tools/security/libmodsecurity/default.nix
+++ b/pkgs/tools/security/libmodsecurity/default.nix
@@ -9,7 +9,7 @@ stdenv.mkDerivation rec {
   version = "3.0.12";
 
   src = fetchFromGitHub {
-    owner = "SpiderLabs";
+    owner = "owasp-modsecurity";
     repo = "ModSecurity";
     rev = "v${version}";
     sha256 = "sha256-WIFAg9LvKAC8e3gpcIxtNHT53AIfPtUTyrv30woxP4M=";
@@ -61,7 +61,7 @@ stdenv.mkDerivation rec {
   };
 
   meta = with lib; {
-    homepage = "https://github.com/SpiderLabs/ModSecurity";
+    homepage = "https://github.com/owasp-modsecurity/ModSecurity";
     description = ''
       ModSecurity v3 library component.
     '';
