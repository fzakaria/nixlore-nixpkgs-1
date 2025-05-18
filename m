From: "Funkeleinhorn" <git@funkeleinhorn.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openrgb: add startupProfile option to service
Date: Sun, 18 May 2025 21:49:45 +0000
Message-ID: <408517.patch.cf47cb7c1043@nixpkgs.nixlore.dev>
In-Reply-To: <408517@nixpkgs.nixlore.dev>
References: <408517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408517/commits/cf47cb7c1043f0b3e555e7962cc8f1e117adc55d
X-GitHub-Login: funkeleinhorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit adds a startupProfile option to the
openrgb service to make it easier to load own color profiles on boot.
---
 nixos/modules/services/hardware/openrgb.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/hardware/openrgb.nix b/nixos/modules/services/hardware/openrgb.nix
index ecbea501fd24..9d5d598db913 100644
--- a/nixos/modules/services/hardware/openrgb.nix
+++ b/nixos/modules/services/hardware/openrgb.nix
@@ -41,6 +41,11 @@ in
       description = "Set server port of openrgb.";
     };
 
+    startupProfile = lib.mkOption {
+      type = lib.types.nullOr (lib.types.str);
+      default = null;
+      description = "The profile file to load from \"/var/lib/OpenRGB\" at startup.";
+    };
   };
 
   config = lib.mkIf cfg.enable {
@@ -61,7 +66,9 @@ in
       serviceConfig = {
         StateDirectory = "OpenRGB";
         WorkingDirectory = "/var/lib/OpenRGB";
-        ExecStart = "${cfg.package}/bin/openrgb --server --server-port ${toString cfg.server.port}";
+        ExecStart =
+          "${cfg.package}/bin/openrgb --server --server-port ${toString cfg.server.port}"
+          + lib.optionalString (builtins.isString cfg.startupProfile) " --profile ${lib.escapeShellArg cfg.startupProfile}";
         Restart = "always";
       };
     };
