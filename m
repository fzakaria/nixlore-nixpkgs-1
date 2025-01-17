From: =?utf-8?q?Rafael_Gir=C3=A3o?= <git@rafael.ovh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nginx: make status page listen only on loopback addresses
Date: Fri, 17 Jan 2025 11:48:03 +0000
Message-ID: <374519.patch.aaa7bff8f8d0@nixpkgs.nixlore.dev>
In-Reply-To: <374519@nixpkgs.nixlore.dev>
References: <374519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374519/commits/aaa7bff8f8d0fb7a74cd3ec2793c5e94c5baf133
X-GitHub-Login: rafaelsgirao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-servers/nginx/default.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
index 70726f126226..374a94a54b79 100644
--- a/nixos/modules/services/web-servers/nginx/default.nix
+++ b/nixos/modules/services/web-servers/nginx/default.nix
@@ -1223,15 +1223,12 @@ in
     services.nginx.virtualHosts.localhost = mkIf cfg.statusPage {
       serverAliases = [ "127.0.0.1" ] ++ lib.optional config.networking.enableIPv6 "[::1]";
       listenAddresses = lib.mkDefault ([
-        "0.0.0.0"
-      ] ++ lib.optional enableIPv6 "[::]");
+        "127.0.0.1"
+      ] ++ lib.optional enableIPv6 "[::1]");
       locations."/nginx_status" = {
         extraConfig = ''
           stub_status on;
           access_log off;
-          allow 127.0.0.1;
-          ${optionalString enableIPv6 "allow ::1;"}
-          deny all;
         '';
       };
     };
