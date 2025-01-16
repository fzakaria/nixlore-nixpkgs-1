From: "lennart" <lennart@cope.cool>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/gollum: add option for base path
Date: Thu, 16 Jan 2025 15:54:13 +0000
Message-ID: <374334.patch.cb53dd737195@nixpkgs.nixlore.dev>
In-Reply-To: <374334@nixpkgs.nixlore.dev>
References: <374334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374334/commits/cb53dd7371951a66161506bd0f15e9fccf3b28b8
X-GitHub-Login: lennartmueh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds option to specify base path, as documented by gollum's README.

  https://github.com/gollum/gollum/blob/v6.1.0/README.md?plain=1#L138
---
 nixos/modules/services/misc/gollum.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/nixos/modules/services/misc/gollum.nix b/nixos/modules/services/misc/gollum.nix
index ccfa63d3823d..e11b4c096c43 100644
--- a/nixos/modules/services/misc/gollum.nix
+++ b/nixos/modules/services/misc/gollum.nix
@@ -58,6 +58,12 @@ in
       description = "Enable uploads of external files";
     };
 
+    base-path = lib.mkOption {
+      type = lib.types.str;
+      default = null;
+      description = "Enable specifying base path";
+    };
+
     user-icons = lib.mkOption {
       type = lib.types.nullOr (
         lib.types.enum [
@@ -162,6 +168,7 @@ in
             ${lib.optionalString cfg.local-time "--local-time"} \
             ${lib.optionalString (cfg.allowUploads != null) "--allow-uploads ${cfg.allowUploads}"} \
             ${lib.optionalString (cfg.user-icons != null) "--user-icons ${cfg.user-icons}"} \
+            ${lib.optionalString (cfg.base-path != null) "--base-path ${cfg.base-path}"} \
             ${cfg.stateDir}
         '';
       };
