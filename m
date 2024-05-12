From: "mood" <74420740+no-mood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] nixos/gnome-keyring: add SSH support by exporting SSH_AUTH_SOCK
Date: Sun, 12 May 2024 01:45:34 +0000
Message-ID: <310978.patch.d65b98ee1535@nixpkgs.nixlore.dev>
In-Reply-To: <310978@nixpkgs.nixlore.dev>
References: <310978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310978/commits/d65b98ee1535248f58e1c77c03626d62318df92f
X-GitHub-Login: no-mood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/desktops/gnome/gnome-keyring.nix | 9 +--------
 1 file changed, 1 insertion(+), 8 deletions(-)

diff --git a/nixos/modules/services/desktops/gnome/gnome-keyring.nix b/nixos/modules/services/desktops/gnome/gnome-keyring.nix
index 4f2befebc90c..ffedd227ec3c 100644
--- a/nixos/modules/services/desktops/gnome/gnome-keyring.nix
+++ b/nixos/modules/services/desktops/gnome/gnome-keyring.nix
@@ -26,14 +26,7 @@ in
         '';
       };
 
-      enableSSHSupport = lib.mkOption {
-        type = lib.types.bool;
-        default = false;
-        description = ''
-          Enable SSH agent support in Gnome Keyring by setting SSH_AUTH_SOCK
-          environment variable correctly.
-        '';
-      };
+      enableSSHSupport = lib.mkEnableOption "SSH agent support for GNOME Keyring by setting the SSH_AUTH_SOCK environment variable";
 
     };
 
