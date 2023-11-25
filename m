From: "jkachmar" <git@jkachmar.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nginx: fix lua_package_path
Date: Sat, 25 Nov 2023 18:30:40 +0000
Message-ID: <269957.patch.cae592ffece1@nixpkgs.nixlore.dev>
In-Reply-To: <269957@nixpkgs.nixlore.dev>
References: <269957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269957/commits/cae592ffece1b1619354ef6868a90707fb5789fd
X-GitHub-Login: jkachmar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

'lua-nginx-module' requires both 'lua-resty-core' and
'lua-resty-lrucache' to be present in 'lua_package_path'.

cf. https://github.com/openresty/lua-nginx-module/issues/1633
---
 .../services/web-servers/nginx/default.nix    | 22 ++++++++++++++++++-
 1 file changed, 21 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
index cf70dc325945..bc2f42a5d661 100644
--- a/nixos/modules/services/web-servers/nginx/default.nix
+++ b/nixos/modules/services/web-servers/nginx/default.nix
@@ -151,6 +151,10 @@ let
       quic_bpf on;
     ''}
 
+    ${optionalString cfg.hasLuaModule ''
+      lua_package_path "${pkgs.luaPackages.lua-resty-core}/lib/?.lua;${pkgs.luaPackages.lua-resty-lrucache}/lib/?.lua;;";
+    ''}
+
     ${cfg.config}
 
     ${optionalString (cfg.eventsConfig != "" || cfg.config == "") ''
@@ -662,6 +666,18 @@ in
         '';
       };
 
+      hasLuaModule = mkOption {
+        type = types.bool;
+        readOnly = true;
+        description = lib.mdDoc ''
+          Predicate that returns true if a `lua` module has been added to
+          `services.nginx.additionalModules`.
+
+          Used to set `lua_package_path` in the nginx config, so that the module
+          can function properly.
+        '';
+      };
+
       logError = mkOption {
         default = "stderr";
         type = types.str;
@@ -1190,9 +1206,13 @@ in
       groups = config.users.groups;
     }) dependentCertNames;
 
-    services.nginx.additionalModules = optional cfg.recommendedBrotliSettings pkgs.nginxModules.brotli
+    services.nginx.additionalModules = lib.optional cfg.recommendedBrotliSettings pkgs.nginxModules.brotli
       ++ lib.optional cfg.recommendedZstdSettings pkgs.nginxModules.zstd;
 
+    services.nginx.hasLuaModule = lib.lists.any
+      (mod: (lib.strings.match "lua" mod.name) != null)
+      config.services.nginx.additionalModules;
+
     services.nginx.virtualHosts.localhost = mkIf cfg.statusPage {
       listenAddresses = lib.mkDefault ([
         "0.0.0.0"
