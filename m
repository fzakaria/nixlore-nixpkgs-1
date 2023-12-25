From: "Zane van Iperen" <zane@zanevaniperen.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/shairport-sync: fix dbus support
Date: Mon, 25 Dec 2023 11:53:43 +0000
Message-ID: <276693.patch.a319ab544f7b@nixpkgs.nixlore.dev>
In-Reply-To: <276693@nixpkgs.nixlore.dev>
References: <276693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276693/commits/a319ab544f7bd5760c73205ccb4922644cdd478c
X-GitHub-Login: vs49688
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds a policy (based off upstream's) that allows root and the configured
user to own/use the main service and MPRIS interface.

Note that the upstream policies cannot be directly used because we allow
configuring the user.
---
 .../services/networking/shairport-sync.nix    | 40 +++++++++++++++++++
 1 file changed, 40 insertions(+)

diff --git a/nixos/modules/services/networking/shairport-sync.nix b/nixos/modules/services/networking/shairport-sync.nix
index 75684eea3ad1..9f39fa0dccae 100644
--- a/nixos/modules/services/networking/shairport-sync.nix
+++ b/nixos/modules/services/networking/shairport-sync.nix
@@ -6,6 +6,37 @@ let
 
   cfg = config.services.shairport-sync;
 
+  # This is based off the upstream versions, but they can't be used directly because
+  # we allow customising the user.
+  dbusPolicy = pkgs.writeTextDir "etc/dbus-1/system.d/shairport-sync-dbus-policy.conf" ''
+    <!-- initial version, based on /etc/dbus-1/system.d/avahi-dbus.conf, with thanks -->
+    <!DOCTYPE busconfig PUBLIC
+              "-//freedesktop//DTD D-BUS Bus Configuration 1.0//EN"
+              "http://www.freedesktop.org/standards/dbus/1.0/busconfig.dtd">
+    <busconfig>
+
+      <!-- Allow users "root" and "${cfg.user}" to own the Shairport Sync services -->
+      <policy user="root">
+        <allow own="org.gnome.ShairportSync"/>
+        <allow own="org.mpris.MediaPlayer2.ShairportSync"/>
+      </policy>
+      <policy user="${cfg.user}">
+        <allow own="org.gnome.ShairportSync"/>
+        <allow own="org.mpris.MediaPlayer2.ShairportSync"/>
+      </policy>
+
+
+      <!-- Allow anyone to invoke methods on Shairport Sync servers -->
+      <policy context="default">
+        <allow send_destination="org.gnome.ShairportSync"/>
+        <allow receive_sender="org.gnome.ShairportSync"/>
+        <allow send_destination="org.mpris.MediaPlayer2.ShairportSync"/>
+        <allow receive_sender="org.mpris.MediaPlayer2.ShairportSync"/>
+      </policy>
+
+    </busconfig>
+  '';
+
 in
 
 {
@@ -103,10 +134,19 @@ in
           ExecStart = "${pkgs.shairport-sync}/bin/shairport-sync ${cfg.arguments}";
           RuntimeDirectory = "shairport-sync";
         };
+
+        environment = {
+          # Force to use system dbus.
+          DBUS_SESSION_BUS_ADDRESS = "unix:path=/run/dbus/system_bus_socket";
+        };
       };
 
     environment.systemPackages = [ pkgs.shairport-sync ];
 
+    services.dbus.packages = [
+      dbusPolicy
+    ];
+
   };
 
 }
