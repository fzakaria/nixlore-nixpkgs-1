From: "magic_rb" <richard@brezak.sk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] `nixos/services/x11/display-managers`: add a way to add extra systemd aware sessions
Date: Tue, 15 Apr 2025 09:18:01 +0000
Message-ID: <398809.patch.573835ed3a06@nixpkgs.nixlore.dev>
In-Reply-To: <398809@nixpkgs.nixlore.dev>
References: <398809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398809/commits/573835ed3a06b7232d60557c46eb4d3bc1e26a2a
X-GitHub-Login: MagicRB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

UWSM wrapped Wayland compositors become systemd-aware, but there is no easy way
to detect UWSM in the session wrapper. So we should at least allow to user to
specify extra systemd-aware sessions, so that UWSM works properly.

Signed-off-by: magic_rb <richard@brezak.sk>
---
 .../services/x11/display-managers/default.nix | 19 +++++++++++++++++--
 1 file changed, 17 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/x11/display-managers/default.nix b/nixos/modules/services/x11/display-managers/default.nix
index e302669f47c5..c39f7ba8512a 100644
--- a/nixos/modules/services/x11/display-managers/default.nix
+++ b/nixos/modules/services/x11/display-managers/default.nix
@@ -46,9 +46,9 @@ let
   fakeSession = action: ''
     session_is_systemd_aware=$(
       IFS=:
-      for i in $XDG_CURRENT_DESKTOP; do
+      for i in $XDG_CURRENT_DESKTOP $XDG_SESSION_DESKTOP; do
         case $i in
-          KDE|GNOME|Pantheon|X-NIXOS-SYSTEMD-AWARE) echo "1"; exit; ;;
+          ${lib.concatStringsSep "|" cfg.displayManager.extraSystemdAwareSessions}) echo "1"; exit; ;;
           *) ;;
         esac
       done
@@ -232,6 +232,14 @@ in
         '';
       };
 
+      extraSystemdAwareSessions = mkOption {
+        type = types.listOf types.str;
+        description = ''
+          A list of sessions that are systemd aware and don't need the
+          systemd awareness workaround. This list will be checked against
+          `$XDG_SESSION_DESKTOP` and `$XDG_CURRENT_DESKTOP`.
+        '';
+      };
     };
 
   };
@@ -241,6 +249,13 @@ in
 
     services.xserver.displayManager.xserverBin = "${pkgs.xorg-server.out}/bin/X";
 
+    services.xserver.displayManager.extraSystemdAwareSessions = [
+      "KDE"
+      "GNOME"
+      "Pantheon"
+      "X-NIXOS-SYSTEMD-AWARE"
+    ];
+
     services.xserver.displayManager.importedVariables = [
       # This is required by user units using the session bus.
       "DBUS_SESSION_BUS_ADDRESS"
