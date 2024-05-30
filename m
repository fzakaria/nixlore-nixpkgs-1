From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/gnome-keyring: enable gnome-keyring for fingerprint authentication'
Date: Thu, 30 May 2024 12:28:56 +0000
Message-ID: <315874.patch.6bb516d45f2c@nixpkgs.nixlore.dev>
In-Reply-To: <315874@nixpkgs.nixlore.dev>
References: <315874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315874/commits/6bb516d45f2cbb56a817adf4c7f0ee680e3cf9e9
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this should be enabled by default if fprintd is enabled
---
 nixos/modules/services/desktops/gnome/gnome-keyring.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/services/desktops/gnome/gnome-keyring.nix b/nixos/modules/services/desktops/gnome/gnome-keyring.nix
index 4a4eeff41c77..02b198fd81cb 100644
--- a/nixos/modules/services/desktops/gnome/gnome-keyring.nix
+++ b/nixos/modules/services/desktops/gnome/gnome-keyring.nix
@@ -43,6 +43,9 @@ in
         gdm-password.enableGnomeKeyring = true;
         gdm-autologin.enableGnomeKeyring = true;
       })
+      (lib.mkIf (config.services.xserver.displayManager.gdm.enable && config.services.fprintd.enable) {
+        gdm-fingerprint.enableGnomeKeyring = true;
+      })
     ];
 
     security.wrappers.gnome-keyring-daemon = {
