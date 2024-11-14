From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] nixos/iso-image: Disable plymouth along with display-manager.service
Date: Thu, 14 Nov 2024 12:11:11 +0000
Message-ID: <355893.patch.3a2e8e97c350@nixpkgs.nixlore.dev>
In-Reply-To: <355893@nixpkgs.nixlore.dev>
References: <355893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355893/commits/3a2e8e97c350d8d6b5482ca071e35bb4f3ac6dc1
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GNOME in particular just breaks if plymouth isn't disabled, because
GDM takes on the role of quitting plymouth in a GNOME
configuration. But if we're disabling the DM, we should disable
plymouth too anyway.
---
 nixos/modules/installer/cd-dvd/iso-image.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/installer/cd-dvd/iso-image.nix b/nixos/modules/installer/cd-dvd/iso-image.nix
index 4fb851651df6..ae34f90b14c9 100644
--- a/nixos/modules/installer/cd-dvd/iso-image.nix
+++ b/nixos/modules/installer/cd-dvd/iso-image.nix
@@ -372,7 +372,7 @@ let
           # to disable this.
           submenu "Disable display-manager" --class quirk-disable-displaymanager {
             ${grubMenuCfg}
-            ${buildMenuAdditionalParamsGrub2 "systemd.mask=display-manager.service"}
+            ${buildMenuAdditionalParamsGrub2 "systemd.mask=display-manager.service plymouth.enable=0"}
           }
 
           # Some laptop and convertibles have the panel installed in an
