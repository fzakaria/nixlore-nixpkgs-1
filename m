From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/nginx: default kTLS to on
Date: Sun, 05 May 2024 22:08:15 +0000
Message-ID: <309392.patch.e32531c14162@nixpkgs.nixlore.dev>
In-Reply-To: <309392@nixpkgs.nixlore.dev>
References: <309392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309392/commits/e32531c14162cb73056b0eab60e80269f33f789e
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As written in the description, kTLS improved performance significantly.

All supported nginx versions are older than 1.21.4 and all supported kernels are at least 4.13,
so turning this on by default should be safe.

see e.g. https://tinselcity.github.io/SSL_Sendfile/ for the version numbers
---
 nixos/modules/services/web-servers/nginx/vhost-options.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-servers/nginx/vhost-options.nix b/nixos/modules/services/web-servers/nginx/vhost-options.nix
index 24fcb101c910..edced0414b53 100644
--- a/nixos/modules/services/web-servers/nginx/vhost-options.nix
+++ b/nixos/modules/services/web-servers/nginx/vhost-options.nix
@@ -184,7 +184,7 @@ with lib;
 
     kTLS = mkOption {
       type = types.bool;
-      default = false;
+      default = true;
       description = ''
         Whether to enable kTLS support.
         Implementing TLS in the kernel (kTLS) improves performance by significantly
