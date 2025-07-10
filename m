From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] nixos/sysupdate: add support for sysupdated/updatectl
Date: Thu, 10 Jul 2025 16:49:32 +0000
Message-ID: <424101.patch.7b981efa880d@nixpkgs.nixlore.dev>
In-Reply-To: <424101@nixpkgs.nixlore.dev>
References: <424101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424101/commits/7b981efa880d3e78beb56df4caaf2240ffee7461
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/systemd/sysupdate.nix | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/system/boot/systemd/sysupdate.nix b/nixos/modules/system/boot/systemd/sysupdate.nix
index 354cd0027c91..1aba22235c12 100644
--- a/nixos/modules/system/boot/systemd/sysupdate.nix
+++ b/nixos/modules/system/boot/systemd/sysupdate.nix
@@ -11,7 +11,14 @@ let
 
   format = pkgs.formats.ini { listToValue = toString; };
 
-  definitionsDirectory = utils.systemdUtils.lib.definitions "sysupdate.d" format cfg.transfers;
+  # TODO: Switch back to using utils.systemdUtils.lib.definitions once
+  # https://github.com/systemd/systemd/pull/38187 is resolved. Also ensure
+  # utils.systemdUtils.lib.definitions is capable of setting a custom file
+  # suffix.
+  sysupdateTransfers = lib.mapAttrs' (name: value: {
+    name = "sysupdate.d/${name}.transfer";
+    value.source = format.generate "${name}.transfer" value;
+  }) cfg.transfers;
 in
 {
   options.systemd.sysupdate = {
@@ -126,8 +133,11 @@ in
       "systemd-sysupdate.timer"
       "systemd-sysupdate-reboot.service"
       "systemd-sysupdate-reboot.timer"
+      "systemd-sysupdated.service"
     ];
 
+    systemd.services.systemd-sysupdated.aliases = [ "dbus-org.freedesktop.sysupdate1.service" ];
+
     systemd.timers = {
       "systemd-sysupdate" = {
         wantedBy = [ "timers.target" ];
@@ -139,7 +149,7 @@ in
       };
     };
 
-    environment.etc."sysupdate.d".source = definitionsDirectory;
+    environment.etc = sysupdateTransfers;
   };
 
   meta.maintainers = with lib.maintainers; [ nikstur ];
