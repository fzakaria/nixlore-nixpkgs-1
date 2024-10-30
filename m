From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nixos/lightdm-greeters/lomiri: Enable lomiri.basics option for shared settings
Date: Wed, 30 Oct 2024 17:46:53 +0000
Message-ID: <352425.patch.d14f6e598623@nixpkgs.nixlore.dev>
In-Reply-To: <352425@nixpkgs.nixlore.dev>
References: <352425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352425/commits/d14f6e598623f22ddc47427fa68a2013faae27a8
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/x11/display-managers/lightdm-greeters/lomiri.nix  | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/services/x11/display-managers/lightdm-greeters/lomiri.nix b/nixos/modules/services/x11/display-managers/lightdm-greeters/lomiri.nix
index ced4d023dfdd..387f485e2fea 100644
--- a/nixos/modules/services/x11/display-managers/lightdm-greeters/lomiri.nix
+++ b/nixos/modules/services/x11/display-managers/lightdm-greeters/lomiri.nix
@@ -22,6 +22,9 @@ in
   };
 
   config = lib.mkIf (ldmcfg.enable && cfg.enable) {
+    # Lomiri greeter == Lomiri shell in special mode, need some basics setup at least
+    services.desktopManager.lomiri.basics = true;
+
     services.xserver.displayManager.lightdm.greeters.gtk.enable = false;
 
     services.xserver.displayManager.lightdm.greeter = lib.mkDefault {
