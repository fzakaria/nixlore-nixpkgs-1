From: "Andreas Fuchs" <asf@boinkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Don't stop systemd-{networkd,resolved,udevd} on config switch
Date: Wed, 08 Jan 2025 18:09:24 +0000
Message-ID: <372196.patch.0c5719fe0ee6@nixpkgs.nixlore.dev>
In-Reply-To: <372196@nixpkgs.nixlore.dev>
References: <372196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372196/commits/0c5719fe0ee6f6187e00f6dcf925531469ca7e59
X-GitHub-Login: antifuchs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These daemons should not be stopped, as they're foundational to a
proper functioning of the system. When switching configurations, they
only need a restart instead of that stop/start cycle.
---
 nixos/modules/services/hardware/udev.nix | 1 +
 nixos/modules/system/boot/networkd.nix   | 1 +
 nixos/modules/system/boot/resolved.nix   | 1 +
 3 files changed, 3 insertions(+)

diff --git a/nixos/modules/services/hardware/udev.nix b/nixos/modules/services/hardware/udev.nix
index 5e9e3148ea73..c5b794e64987 100644
--- a/nixos/modules/services/hardware/udev.nix
+++ b/nixos/modules/services/hardware/udev.nix
@@ -463,6 +463,7 @@ in
     systemd.services.systemd-udevd = {
       restartTriggers = [ config.environment.etc."udev/rules.d".source ];
       notSocketActivated = true;
+      stopIfChanged = false;
     };
   };
 
diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
index 831b665029fe..6a63808cf2e4 100644
--- a/nixos/modules/system/boot/networkd.nix
+++ b/nixos/modules/system/boot/networkd.nix
@@ -2902,6 +2902,7 @@ let
         ];
         aliases = [ "dbus-org.freedesktop.network1.service" ];
         notSocketActivated = true;
+        stopIfChanged = false;
       };
 
       networking.iproute2 = mkIf (cfg.config.addRouteTablesToIPRoute2 && cfg.config.routeTables != { }) {
diff --git a/nixos/modules/system/boot/resolved.nix b/nixos/modules/system/boot/resolved.nix
index 987480521d1c..f6d76d727aa9 100644
--- a/nixos/modules/system/boot/resolved.nix
+++ b/nixos/modules/system/boot/resolved.nix
@@ -194,6 +194,7 @@ in
         wantedBy = [ "sysinit.target" ];
         aliases = [ "dbus-org.freedesktop.resolve1.service" ];
         restartTriggers = [ config.environment.etc."systemd/resolved.conf".source ];
+        stopIfChanged = false;
       };
 
       environment.etc =
