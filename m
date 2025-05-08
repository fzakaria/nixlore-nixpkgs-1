From: "Stefan Mielke" <stefan@tan3.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] httpd: change redirect status code to 301 when using forceSSL
Date: Thu, 08 May 2025 16:41:05 +0000
Message-ID: <405295.patch.58521a94fdd4@nixpkgs.nixlore.dev>
In-Reply-To: <405295@nixpkgs.nixlore.dev>
References: <405295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405295/commits/58521a94fdd451efc96e6d85950dc1eaaa5f868e
X-GitHub-Login: caplod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-servers/apache-httpd/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-servers/apache-httpd/default.nix b/nixos/modules/services/web-servers/apache-httpd/default.nix
index 0363b0ab6923..e77d9aa02f28 100644
--- a/nixos/modules/services/web-servers/apache-httpd/default.nix
+++ b/nixos/modules/services/web-servers/apache-httpd/default.nix
@@ -232,7 +232,7 @@ let
                     RewriteEngine on
                     RewriteCond %{REQUEST_URI} !^/.well-known/acme-challenge [NC]
                     RewriteCond %{HTTPS} off
-                    RewriteRule (.*) https://%{HTTP_HOST}%{REQUEST_URI}
+                    RewriteRule (.*) https://%{HTTP_HOST}%{REQUEST_URI} [L,R=301]
                 </IfModule>
               ''
             else
