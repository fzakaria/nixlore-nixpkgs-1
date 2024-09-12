From: "Izorkin" <izorkin@elven.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nginx: add option addMimeTypes
Date: Thu, 12 Sep 2024 16:45:02 +0000
Message-ID: <341414.patch.014acd08523e@nixpkgs.nixlore.dev>
In-Reply-To: <341414@nixpkgs.nixlore.dev>
References: <341414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341414/commits/014acd08523e3c2376fd19abe009d76ee10cfb0f
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2511.section.md   |  2 ++
 .../services/web-servers/nginx/default.nix    | 33 +++++++++++++++++--
 2 files changed, 32 insertions(+), 3 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2511.section.md b/nixos/doc/manual/release-notes/rl-2511.section.md
index 588eff3b51b5..bc736834d3a7 100644
--- a/nixos/doc/manual/release-notes/rl-2511.section.md
+++ b/nixos/doc/manual/release-notes/rl-2511.section.md
@@ -133,6 +133,8 @@
 
 - `libvirt` now supports using `nftables` backend.
 
+- Added `services.nginx.addMimeTypes` parameter for include custom mime-types.
+
 - `services.ntpd-rs` now performs configuration validation.
 
 - `services.postsrsd` now automatically integrates with the local Postfix instance, when enabled. This behavior can disabled using the [services.postsrsd.configurePostfix](#opt-services.postsrsd.configurePostfix) option.
diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
index 6eeca99434e1..20a84759e35c 100644
--- a/nixos/modules/services/web-servers/nginx/default.nix
+++ b/nixos/modules/services/web-servers/nginx/default.nix
@@ -149,9 +149,19 @@ let
     )
   );
 
+  mimeTypesConfig = lib.concatLines (
+    flip mapAttrsToList cfg.addMimeTypes (
+      mimeType: extensions: ''
+        ${mimeType} ${concatStringsSep " " extensions};
+      ''
+    )
+  );
+
   commonHttpConfig = ''
-    # Load mime types and configure maximum size of the types hash tables.
-    include ${cfg.defaultMimeTypes};
+    # Load mime types.
+    ${optionalString (cfg.defaultMimeTypes != null) "include ${cfg.defaultMimeTypes};"}
+    ${optionalString (cfg.addMimeTypes != { }) "types {\n${mimeTypesConfig}\n}"}
+    # Configure maximum size of the types hash tables.
     types_hash_max_size ${toString cfg.typesHashMaxSize};
 
     include ${cfg.package}/conf/fastcgi.conf;
@@ -755,7 +765,7 @@ in
       };
 
       defaultMimeTypes = mkOption {
-        type = types.path;
+        type = types.nullOr types.path;
         default = "${pkgs.mailcap}/etc/nginx/mime.types";
         defaultText = literalExpression "$''{pkgs.mailcap}/etc/nginx/mime.types";
         example = literalExpression "$''{pkgs.nginx}/conf/mime.types";
@@ -766,6 +776,23 @@ in
         '';
       };
 
+      addMimeTypes = mkOption {
+        type = types.submodule {
+          freeformType = types.attrsOf (types.listOf types.str);
+        };
+        default = { };
+        example = literalExpression ''
+          "application/atom+xml" = [ "atom" ];
+          "image/jpeg" = [ "jpg" "jpef" ];
+          "text/css" = [ "css" ];
+        '';
+        description = ''
+          Enabling custom mime types to an existing list {option}`services.nginx.defaultMimeTypes`.
+          This option does not allow overriding existing mime-types in
+          {option}`services.nginx.defaultMimeTypes` and may cause duplicate mime-types.
+        '';
+      };
+
       package = mkOption {
         default = pkgs.nginxStable;
         defaultText = literalExpression "pkgs.nginxStable";
