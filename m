From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/treewide: Add context to ad hoc warnings
Date: Wed, 02 Oct 2024 17:03:55 +0000
Message-ID: <345975.patch.d9c65e5e481a@nixpkgs.nixlore.dev>
In-Reply-To: <345975@nixpkgs.nixlore.dev>
References: <345975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345975/commits/d9c65e5e481ab962e4bbdfbae1ce572d89e2609d
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/fonts/fontconfig.nix              | 2 +-
 nixos/modules/installer/tools/tools.nix                | 4 ++--
 nixos/modules/misc/documentation.nix                   | 2 +-
 nixos/modules/security/pam.nix                         | 2 +-
 nixos/modules/services/networking/nebula.nix           | 2 +-
 nixos/modules/services/security/oauth2-proxy-nginx.nix | 4 ++--
 nixos/modules/services/web-apps/wordpress.nix          | 6 +++---
 7 files changed, 11 insertions(+), 11 deletions(-)

diff --git a/nixos/modules/config/fonts/fontconfig.nix b/nixos/modules/config/fonts/fontconfig.nix
index 205fd1fa7b96..a4e6edfec28d 100644
--- a/nixos/modules/config/fonts/fontconfig.nix
+++ b/nixos/modules/config/fonts/fontconfig.nix
@@ -395,7 +395,7 @@ in
               let
                 from = "fonts.fontconfig.hinting.style";
                 val' = lib.removePrefix "hint" val;
-                warning = "The option `${from}` contains a deprecated value `${val}`. Use `${val'}` instead.";
+                warning = "${config.system.diagnostics.prefix}The option `${from}` contains a deprecated value `${val}`. Use `${val'}` instead.";
               in
               lib.warnIf (lib.hasPrefix "hint" val) warning val';
           };
diff --git a/nixos/modules/installer/tools/tools.nix b/nixos/modules/installer/tools/tools.nix
index ee7c3e8c887f..c8d7fbcfff83 100644
--- a/nixos/modules/installer/tools/tools.nix
+++ b/nixos/modules/installer/tools/tools.nix
@@ -252,8 +252,8 @@ in
       # These may be used in auxiliary scripts (ie not part of toplevel), so they are defined unconditionally.
       system.build = {
         inherit nixos-generate-config nixos-install nixos-rebuild;
-        nixos-option = lib.warn "Accessing nixos-option through `config.system.build` is deprecated, use `pkgs.nixos-option` instead." pkgs.nixos-option;
-        nixos-enter = lib.warn "Accessing nixos-enter through `config.system.build` is deprecated, use `pkgs.nixos-enter` instead." pkgs.nixos-enter;
+        nixos-option = lib.warn "${config.system.diagnostics.prefix}Accessing nixos-option through `config.system.build` is deprecated, use `pkgs.nixos-option` instead." pkgs.nixos-option;
+        nixos-enter = lib.warn "${config.system.diagnostics.prefix}Accessing nixos-enter through `config.system.build` is deprecated, use `pkgs.nixos-enter` instead." pkgs.nixos-enter;
       };
     }
   ];
diff --git a/nixos/modules/misc/documentation.nix b/nixos/modules/misc/documentation.nix
index 26323e14b901..3fb7d18d8950 100644
--- a/nixos/modules/misc/documentation.nix
+++ b/nixos/modules/misc/documentation.nix
@@ -75,7 +75,7 @@ let
           (name: value:
             let
               wholeName = "${namePrefix}.${name}";
-              guard = warn "Attempt to evaluate package ${wholeName} in option documentation; this is not supported and will eventually be an error. Use `mkPackageOption{,MD}` or `literalExpression` instead.";
+              guard = warn "${config.system.diagnostics.prefix}Attempt to evaluate package ${wholeName} in option documentation; this is not supported and will eventually be an error. Use `mkPackageOption{,MD}` or `literalExpression` instead.";
             in if isAttrs value then
               scrubDerivations wholeName value
               // optionalAttrs (isDerivation value) {
diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
index 2ff08cbfde81..727b30c3ed85 100644
--- a/nixos/modules/security/pam.nix
+++ b/nixos/modules/security/pam.nix
@@ -1595,7 +1595,7 @@ in
         # TODO(@uninsane): replace this warning + lib.filter with just an assertion
         (map (modulePath: lib.warnIfNot
           (lib.hasPrefix "/" modulePath)
-          ''non-absolute PAM modulePath "${modulePath}" is unsupported by apparmor and will be treated as an error by future versions of nixpkgs; see <https://github.com/NixOS/nixpkgs/pull/314791>''
+          ''${config.system.diagnostics.prefix}non-absolute PAM modulePath "${modulePath}" is unsupported by apparmor and will be treated as an error by future versions of nixpkgs; see <https://github.com/NixOS/nixpkgs/pull/314791>''
           modulePath
         ))
         (lib.filter (lib.hasPrefix "/"))
diff --git a/nixos/modules/services/networking/nebula.nix b/nixos/modules/services/networking/nebula.nix
index 477731f3f5a4..ca9ee75c0b28 100644
--- a/nixos/modules/services/networking/nebula.nix
+++ b/nixos/modules/services/networking/nebula.nix
@@ -205,7 +205,7 @@ in
           warnIf
             ((settings.lighthouse.am_lighthouse || settings.relay.am_relay) && settings.listen.port == 0)
             ''
-              Nebula network '${netName}' is configured as a lighthouse or relay, and its port is ${builtins.toString settings.listen.port}.
+              ${config.system.diagnostics.prefix}Nebula network '${netName}' is configured as a lighthouse or relay, and its port is ${builtins.toString settings.listen.port}.
               You will likely experience connectivity issues: https://nebula.defined.net/docs/config/listen/#listenport
             ''
             settings
diff --git a/nixos/modules/services/security/oauth2-proxy-nginx.nix b/nixos/modules/services/security/oauth2-proxy-nginx.nix
index 2dffeb993803..4e3b6bce3b40 100644
--- a/nixos/modules/services/security/oauth2-proxy-nginx.nix
+++ b/nixos/modules/services/security/oauth2-proxy-nginx.nix
@@ -1,4 +1,4 @@
-{ config, lib, ... }:
+{ config, lib, options, ... }:
 let
   cfg = config.services.oauth2-proxy.nginx;
 in
@@ -46,7 +46,7 @@ in
         };
         oldType = lib.types.listOf lib.types.str;
         convertFunc = x:
-          lib.warn "services.oauth2-proxy.nginx.virtualHosts should be an attrset, found ${lib.generators.toPretty {} x}"
+          lib.warn "${options.services.oauth2-proxy.nginx.virtualHosts} should be an attrset, found ${lib.generators.toPretty {} x}"
           lib.genAttrs x (_: {});
         newType = lib.types.attrsOf vhostSubmodule;
       in lib.types.coercedTo oldType convertFunc newType;
diff --git a/nixos/modules/services/web-apps/wordpress.nix b/nixos/modules/services/web-apps/wordpress.nix
index c0863a3fe7a9..c4bfb022e90a 100644
--- a/nixos/modules/services/web-apps/wordpress.nix
+++ b/nixos/modules/services/web-apps/wordpress.nix
@@ -104,7 +104,7 @@ let
     fi
   '';
 
-  siteOpts = { lib, name, config, ... }:
+  siteOpts = { lib, name, config, options, ... }:
     {
       options = {
         package = mkPackageOption pkgs "wordpress" { };
@@ -130,7 +130,7 @@ let
         plugins = mkOption {
           type = with types; coercedTo
             (listOf path)
-            (l: warn "setting this option with a list is deprecated"
+            (l: warn "setting ${options.plugins} with a list is deprecated"
               listToAttrs (map (p: nameValuePair (p.name or (throw "${p} does not have a name")) p) l))
             (attrsOf path);
           default = {};
@@ -151,7 +151,7 @@ let
         themes = mkOption {
           type = with types; coercedTo
             (listOf path)
-            (l: warn "setting this option with a list is deprecated"
+            (l: warn "setting ${options.themes} with a list is deprecated"
               listToAttrs (map (p: nameValuePair (p.name or (throw "${p} does not have a name")) p) l))
             (attrsOf path);
           default = { inherit (pkgs.wordpressPackages.themes) twentytwentyfour; };
