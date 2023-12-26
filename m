From: "Izorkin" <izorkin@elven.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nginx: add index option in virtual hosts
Date: Tue, 26 Dec 2023 08:25:42 +0000
Message-ID: <276863.patch.a70364c0fe3a@nixpkgs.nixlore.dev>
In-Reply-To: <276863@nixpkgs.nixlore.dev>
References: <276863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276863/commits/a70364c0fe3a64afee0b2854a38d43bf91791daa
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-servers/nginx/default.nix     | 1 +
 .../modules/services/web-servers/nginx/vhost-options.nix | 9 +++++++++
 2 files changed, 10 insertions(+)

diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
index 145c86028de8..39fb54c31ce7 100644
--- a/nixos/modules/services/web-servers/nginx/default.nix
+++ b/nixos/modules/services/web-servers/nginx/default.nix
@@ -417,6 +417,7 @@ let
           ${mkBasicAuth vhostName vhost}
 
           ${optionalString (vhost.root != null) "root ${vhost.root};"}
+          ${optionalString (vhost.index != null) "index ${vhost.index};"}
 
           ${optionalString (vhost.globalRedirect != null) ''
             location / {
diff --git a/nixos/modules/services/web-servers/nginx/vhost-options.nix b/nixos/modules/services/web-servers/nginx/vhost-options.nix
index 895fa8499715..7dcf34154764 100644
--- a/nixos/modules/services/web-servers/nginx/vhost-options.nix
+++ b/nixos/modules/services/web-servers/nginx/vhost-options.nix
@@ -286,6 +286,15 @@ with lib;
       '';
     };
 
+    index = mkOption {
+      type = types.nullOr types.str;
+      default = null;
+      example = "index.php index.html";
+      description = ''
+        Adds index directive.
+      '';
+    };
+
     default = mkOption {
       type = types.bool;
       default = false;
