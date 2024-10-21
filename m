From: "andre4ik3" <andre4ik3@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] Use systemd units from tiny-dfr package as well
Date: Mon, 21 Oct 2024 11:26:54 +0000
Message-ID: <350219.patch.129b52a7e91f@nixpkgs.nixlore.dev>
In-Reply-To: <350219@nixpkgs.nixlore.dev>
References: <350219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350219/commits/129b52a7e91f5a702bcf17aa70229082c4950ebf
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/apple-touchbar.nix | 26 +----------------------
 1 file changed, 1 insertion(+), 25 deletions(-)

diff --git a/nixos/modules/hardware/apple-touchbar.nix b/nixos/modules/hardware/apple-touchbar.nix
index 65ce99ef1d3e..af2431732399 100644
--- a/nixos/modules/hardware/apple-touchbar.nix
+++ b/nixos/modules/hardware/apple-touchbar.nix
@@ -30,31 +30,7 @@ in
 
     environment.etc."tiny-dfr/config.toml".source = cfgFile;
 
-    systemd.services."systemd-backlight@backlight:228200000.display-pipe.0" = {};
-    systemd.services."systemd-backlight@backlight:appletb_backlight" = {};
-
-    systemd.services.tiny-dfr = {
-      enable = true;
-      description = "Tiny Apple silicon touch bar daemon";
-      after = [
-        "systemd-user-sessions.service"
-        "getty@tty1.service"
-        "systemd-logind.service"
-        "dev-tiny_dfr_display.device"
-        "dev-tiny_dfr_backlight.device"
-        "dev-tiny_dfr_display_backlight.device"
-      ] ++ optional config.boot.plymouth.enable "plymouth-quit.service";
-      bindsTo = [
-        "dev-tiny_dfr_display.device"
-        "dev-tiny_dfr_backlight.device"
-        "dev-tiny_dfr_display_backlight.device"
-      ];
-      serviceConfig = {
-        ExecStart = "${pkgs.tiny-dfr}/bin/tiny-dfr";
-        Restart = "always";
-      };
-    };
-
+    systemd.packages = with pkgs; [ tiny-dfr ];
     services.udev.packages = with pkgs; [ tiny-dfr ];
   };
 }
