From: "Joshua Park" <123624726+joshprk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/oink: add `environmentFile` option
Date: Mon, 09 Jun 2025 19:36:46 +0000
Message-ID: <415394.patch.8476d9ee2594@nixpkgs.nixlore.dev>
In-Reply-To: <415394@nixpkgs.nixlore.dev>
References: <415394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415394/commits/8476d9ee25949517612e838a96adf79d3d06e079
X-GitHub-Login: joshprk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/oink.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/nixos/modules/services/networking/oink.nix b/nixos/modules/services/networking/oink.nix
index e98c1690ee52..8fbeb61ddc2e 100644
--- a/nixos/modules/services/networking/oink.nix
+++ b/nixos/modules/services/networking/oink.nix
@@ -77,6 +77,19 @@ in
         Porkbun's control panel.
       '';
     };
+    environmentFile = lib.mkOption {
+      description = ''
+        Environment file to be passed to the systemd service.
+
+        Useful for passing secrets to the service to prevent them from
+        being world-readable in the Nix store. In order to set your API
+        keys for Porkbun, ensure `OINK_OVERRIDE_SECRETAPIKEY` and
+        `OINK_OVERRIDE_APIKEY` are both set.
+      '';
+      type = lib.types.nullOr lib.types.path;
+      default = null;
+      example = "/var/lib/secrets/oinkSecrets";
+    };
   };
 
   config = lib.mkIf cfg.enable {
@@ -85,6 +98,7 @@ in
       after = [ "network.target" ];
       wantedBy = [ "multi-user.target" ];
       script = "${cfg.package}/bin/oink -c ${oinkConfig}";
+      serviceConfig.EnvironmentFile = lib.optional (cfg.environmentFile != null) cfg.environmentFile;
     };
   };
 }
