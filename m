From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] Revert "nixos/gnome-keyring: enable gnome-keyring for fingerprint authentication'"
Date: Wed, 03 Jul 2024 14:03:55 +0000
Message-ID: <324347.patch.0e83d6737370@nixpkgs.nixlore.dev>
In-Reply-To: <324347@nixpkgs.nixlore.dev>
References: <324347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324347/commits/0e83d6737370e1cfeb11bf3c42a428e7279bbaf8
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`gdm-fingerprint` PAM module is defined using the `text` option, so the option here is a no-op.

This reverts commit 6bb516d45f2cbb56a817adf4c7f0ee680e3cf9e9.
---
 nixos/modules/services/desktops/gnome/gnome-keyring.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/nixos/modules/services/desktops/gnome/gnome-keyring.nix b/nixos/modules/services/desktops/gnome/gnome-keyring.nix
index 96089d718c17..5f0542769ca6 100644
--- a/nixos/modules/services/desktops/gnome/gnome-keyring.nix
+++ b/nixos/modules/services/desktops/gnome/gnome-keyring.nix
@@ -43,9 +43,6 @@ in
         gdm-password.enableGnomeKeyring = true;
         gdm-autologin.enableGnomeKeyring = true;
       })
-      (lib.mkIf (config.services.xserver.displayManager.gdm.enable && config.services.fprintd.enable) {
-        gdm-fingerprint.enableGnomeKeyring = true;
-      })
     ];
 
     security.wrappers.gnome-keyring-daemon = {
