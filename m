From: "Nishimara" <admin@abdulakh.fun>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xray: add loadCredential option
Date: Tue, 23 Jul 2024 20:50:21 +0000
Message-ID: <329507.patch.5b0d08b8a242@nixpkgs.nixlore.dev>
In-Reply-To: <329507@nixpkgs.nixlore.dev>
References: <329507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329507/commits/5b0d08b8a2426c743e9e8c12fd7b46c3ee217229
X-GitHub-Login: Nishimara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/xray.nix | 17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/xray.nix b/nixos/modules/services/networking/xray.nix
index 40a154d8d030..958351fab9d9 100644
--- a/nixos/modules/services/networking/xray.nix
+++ b/nixos/modules/services/networking/xray.nix
@@ -19,13 +19,14 @@ with lib;
       package = mkPackageOption pkgs "xray" { };
 
       settingsFile = mkOption {
-        type = types.nullOr types.path;
+        type = with types; nullOr (either path (strMatching "^\\$\\{CREDENTIALS_DIRECTORY}/.+"));
         default = null;
         example = "/etc/xray/config.json";
         description = ''
-          The absolute path to the configuration file.
+          The absolute path to the configuration file or path via $\{CREDENTIALS_DIRECTORY}.
 
           Either `settingsFile` or `settings` must be specified.
+          To use $\{CREDENTIALS_DIRECTORY} you must set loadCredential option.
 
           See <https://www.v2fly.org/en_US/config/overview.html>.
         '';
@@ -52,6 +53,17 @@ with lib;
           See <https://www.v2fly.org/en_US/config/overview.html>.
         '';
       };
+
+      loadCredential = mkOption {
+        type = types.nullOr types.str;
+        default = null;
+        example = ''
+          config.json:/etc/secrets/xray.json
+        '';
+        description = ''
+          Value to pass to xray service in LoadCredential
+        '';
+      };
     };
 
   };
@@ -86,6 +98,7 @@ with lib;
         CapabilityBoundingSet = "CAP_NET_ADMIN CAP_NET_BIND_SERVICE";
         AmbientCapabilities = "CAP_NET_ADMIN CAP_NET_BIND_SERVICE";
         NoNewPrivileges = true;
+        LoadCredential = mkIf (cfg.loadCredential != null) cfg.loadCredential;
       };
     };
   };
