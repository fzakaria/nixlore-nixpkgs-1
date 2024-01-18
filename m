From: "frenetic00" <50942055+frenetic00@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/gdm: add disableUserList option
Date: Thu, 18 Jan 2024 21:33:23 +0000
Message-ID: <281876.patch.727b01b34f35@nixpkgs.nixlore.dev>
In-Reply-To: <281876@nixpkgs.nixlore.dev>
References: <281876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281876/commits/727b01b34f359f39289de370d91548fd163de429
X-GitHub-Login: frenetic00
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Provides an option to disable or enable the user list in GDM.
---
 nixos/modules/services/x11/display-managers/gdm.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/nixos/modules/services/x11/display-managers/gdm.nix b/nixos/modules/services/x11/display-managers/gdm.nix
index 400e5601dc59..f21e8e1652b8 100644
--- a/nixos/modules/services/x11/display-managers/gdm.nix
+++ b/nixos/modules/services/x11/display-managers/gdm.nix
@@ -97,6 +97,14 @@ in
         type = types.bool;
       };
 
+      disableUserList = mkOption {
+        default = false;
+        description = lib.mdDoc ''
+          Disable the user list shown on the on the GNOME Display Manager login screen.
+        '';
+        type = types.bool;
+      };
+
       banner = mkOption {
         type = types.nullOr types.lines;
         default = null;
@@ -256,6 +264,10 @@ in
         banner-message-enable = true;
         banner-message-text = cfg.gdm.banner;
       };
+    }] ++ lib.optionals (cfg.gdm.disableUserList != null) [{
+      settings."org/gnome/login-screen" = {
+        disable-user-list = cfg.gdm.disableUserList;
+      };
     }] ++ [ "${gdm}/share/gdm/greeter-dconf-defaults" ];
 
     # Use AutomaticLogin if delay is zero, because it's immediate.
