From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] nixos/gnome: Install MBROLA voices
Date: Sat, 06 Jul 2024 21:45:35 +0000
Message-ID: <325124.patch.38dd1a60fd96@nixpkgs.nixlore.dev>
In-Reply-To: <325124@nixpkgs.nixlore.dev>
References: <325124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325124/commits/38dd1a60fd9685cf172eea032a52ee5dd6523fac
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These provide slightly nicer pronunciation.
Since we plan to stop hardcoding the path to the voices in `espeak-ng`,
we need to pull them through the NixOS module.
---
 nixos/modules/services/x11/desktop-managers/gnome.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/x11/desktop-managers/gnome.nix b/nixos/modules/services/x11/desktop-managers/gnome.nix
index 11d5fcbfee23..e572c08b4d09 100644
--- a/nixos/modules/services/x11/desktop-managers/gnome.nix
+++ b/nixos/modules/services/x11/desktop-managers/gnome.nix
@@ -329,6 +329,7 @@ in
       services.gnome.rygel.enable = mkDefault true;
       services.gvfs.enable = true;
       services.system-config-printer.enable = (lib.mkIf config.services.printing.enable (mkDefault true));
+      programs.mbrola-voices.enable = notExcluded pkgs.orca;
 
       systemd.packages = with pkgs.gnome; [
         gnome-session
