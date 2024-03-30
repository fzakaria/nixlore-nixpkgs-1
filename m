From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/wordpress: Add HTTPS support for Caddy
Date: Sat, 30 Mar 2024 18:38:47 +0000
Message-ID: <300304.patch.ed8458dd190f@nixpkgs.nixlore.dev>
In-Reply-To: <300304@nixpkgs.nixlore.dev>
References: <300304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300304/commits/ed8458dd190f3358dd3008b7c49f7669ac9d491c
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/wordpress.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/wordpress.nix b/nixos/modules/services/web-apps/wordpress.nix
index 827db987890e..6297e292d448 100644
--- a/nixos/modules/services/web-apps/wordpress.nix
+++ b/nixos/modules/services/web-apps/wordpress.nix
@@ -341,6 +341,12 @@ let
           '';
         };
 
+        https = mkOption {
+          type = types.bool;
+          default = false;
+          description = lib.mdDoc "Enable ACME and HTTPS for webserver Caddy.";
+        };
+
       };
 
       config.virtualHost.hostName = mkDefault name;
@@ -545,7 +551,7 @@ in
     services.caddy = {
       enable = true;
       virtualHosts = mapAttrs' (hostName: cfg: (
-        nameValuePair "http://${hostName}" {
+        nameValuePair "${if cfg.https then "https" else "http"}://${hostName}" {
           extraConfig = ''
             root    * /${pkg hostName cfg}/share/wordpress
             file_server
