From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/gnome: Allow removal of default fonts with `environment.gnome.excludePackages`
Date: Thu, 08 May 2025 12:44:19 +0000
Message-ID: <405225.patch.b9e74b654e53@nixpkgs.nixlore.dev>
In-Reply-To: <405225@nixpkgs.nixlore.dev>
References: <405225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405225/commits/b9e74b654e530a8f5e9a6c4bf399331db6706c65
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

People are particular about fonts that they have installed on their systems.
---
 nixos/modules/services/x11/desktop-managers/gnome.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/x11/desktop-managers/gnome.nix b/nixos/modules/services/x11/desktop-managers/gnome.nix
index 1341b9f5ae1a..26950872bba1 100644
--- a/nixos/modules/services/x11/desktop-managers/gnome.nix
+++ b/nixos/modules/services/x11/desktop-managers/gnome.nix
@@ -378,9 +378,9 @@ in
 
       services.orca.enable = notExcluded pkgs.orca;
 
-      fonts.packages = [
+      fonts.packages = utils.removePackagesByName [
         pkgs.adwaita-fonts
-      ];
+      ] config.environment.gnome.excludePackages;
 
       # Adapt from https://gitlab.gnome.org/GNOME/gnome-build-meta/blob/gnome-48/elements/core/meta-gnome-core-shell.bst
       environment.systemPackages =
