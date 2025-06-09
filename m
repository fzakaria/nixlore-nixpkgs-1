From: "Edgar Vincent" <e-v@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/pipewire: remove obsolete comment
Date: Mon, 09 Jun 2025 15:35:56 +0000
Message-ID: <415344.patch.76dd00a305db@nixpkgs.nixlore.dev>
In-Reply-To: <415344@nixpkgs.nixlore.dev>
References: <415344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415344/commits/76dd00a305dbe83e74f43848e2fe0e009de205a1
X-GitHub-Login: edgar-vincent
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since 05b4964, the pipewire-pulse system service and socket are
enabled when the `systemWide' option is set to `true'.
---
 nixos/modules/services/desktops/pipewire/pipewire.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/nixos/modules/services/desktops/pipewire/pipewire.nix b/nixos/modules/services/desktops/pipewire/pipewire.nix
index 5f1de7e63f3f..6e90855114e0 100644
--- a/nixos/modules/services/desktops/pipewire/pipewire.nix
+++ b/nixos/modules/services/desktops/pipewire/pipewire.nix
@@ -359,8 +359,7 @@ in
     systemd.services.pipewire.bindsTo = [ "dbus.service" ];
     systemd.user.services.pipewire.bindsTo = [ "dbus.service" ];
 
-    # Enable either system or user units.  Note that for pipewire-pulse there
-    # are only user units, which work in both cases.
+    # Enable either system or user units.
     systemd.sockets.pipewire.enable = cfg.systemWide;
     systemd.services.pipewire.enable = cfg.systemWide;
     systemd.user.sockets.pipewire.enable = !cfg.systemWide;
