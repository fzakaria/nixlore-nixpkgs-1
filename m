From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 087/100] nginxModules.modsecurity: v1.0.3 -> 0b4f0cf (unstable)
Date: Mon, 17 Mar 2025 20:56:40 +0000
Message-ID: <390765.patch.f68d5a32d230@nixpkgs.nixlore.dev>
In-Reply-To: <390765@nixpkgs.nixlore.dev>
References: <390765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390765/commits/f68d5a32d23093fd3f8e82bc605599aee65c3220
X-GitHub-Login: StoppingBuck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update to get compatability to modsecurity 3.0.14.

(cherry picked from commit 3770c96104d1e8f386b38a539adb66689443ce79)
---
 pkgs/servers/http/nginx/modules.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/http/nginx/modules.nix b/pkgs/servers/http/nginx/modules.nix
index c07d1628e939..92b493d4aced 100644
--- a/pkgs/servers/http/nginx/modules.nix
+++ b/pkgs/servers/http/nginx/modules.nix
@@ -432,10 +432,11 @@ let self = {
     name = "modsecurity";
     src = fetchFromGitHub {
       name = "modsecurity-nginx";
-      owner = "SpiderLabs";
+      owner = "owasp-modsecurity";
       repo = "ModSecurity-nginx";
-      rev = "v1.0.3";
-      sha256 = "sha256-xp0/eqi5PJlzb9NaUbNnzEqNcxDPyjyNwZOwmlv1+ag=";
+      # unstable 2025-02-17
+      rev = "0b4f0cf38502f34a30c8543039f345cfc075670d";
+      hash = "sha256-P3IwKFR4NbaMXYY+O9OHfZWzka4M/wr8sJpX94LzQTU=";
     };
 
     inputs = [ curl geoip libmodsecurity libxml2 lmdb yajl ];
