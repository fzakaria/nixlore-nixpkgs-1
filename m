From: "Bestest-Coder" <techlord18@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/frp: added environment file option and support
Date: Sat, 03 May 2025 22:00:28 +0000
Message-ID: <404012.patch.a3953a3ff05b@nixpkgs.nixlore.dev>
In-Reply-To: <404012@nixpkgs.nixlore.dev>
References: <404012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404012/commits/a3953a3ff05b3b6eecfe8c70bbbc580ef29b1146
X-GitHub-Login: Bestest-Coder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/frp.nix | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/nixos/modules/services/networking/frp.nix b/nixos/modules/services/networking/frp.nix
index b09d54f47827..8cdcd6538fa5 100644
--- a/nixos/modules/services/networking/frp.nix
+++ b/nixos/modules/services/networking/frp.nix
@@ -44,6 +44,20 @@ in
           serverPort = 7000;
         };
       };
+
+      environmentFile = lib.mkOption {
+        type = lib.types.nullOr lib.types.path;
+        default = null;
+        example = "/var/lib/frp.env";
+        description = ''
+          Environment file as defined in `systemd.exec(5).
+
+          Variables can be referenced in the configuration file using the standard Go format
+          ```
+          serverAddr = "{{.Envs.FRP_SERVER_ADDR }}"
+          ```
+        '';
+      };
     };
   };
 
@@ -88,6 +102,7 @@ in
             PrivateMounts = true;
             SystemCallArchitectures = "native";
             SystemCallFilter = [ "@system-service" ];
+            EnvironmentFile = lib.mkIf (cfg.environmentFile != null) cfg.environmentFile;
           };
         };
       };
