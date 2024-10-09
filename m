From: "Ate329" <justin.he814@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] add defualt remote
Date: Wed, 09 Oct 2024 21:58:12 +0000
Message-ID: <347605.patch.35e0c780ca09@nixpkgs.nixlore.dev>
In-Reply-To: <347605@nixpkgs.nixlore.dev>
References: <347605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347605/commits/35e0c780ca09b0810d367b5f263cff98faeb503d
X-GitHub-Login: zyhe16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/desktops/flatpak.md  | 1 +
 nixos/modules/services/desktops/flatpak.nix | 9 +++++++--
 2 files changed, 8 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/desktops/flatpak.md b/nixos/modules/services/desktops/flatpak.md
index 03f54c6c85d8..cf4859cf7910 100644
--- a/nixos/modules/services/desktops/flatpak.md
+++ b/nixos/modules/services/desktops/flatpak.md
@@ -69,6 +69,7 @@ Important notes:
 - The `update.auto.enable` option defaults to `false`. When set to `true`, it allows automatic updates of installed Flatpak packages.
 - The `update.auto.onCalendar` option uses systemd calendar syntax. If not set, no timer will be created even if `update.auto.enable` is `true`.
 - The `update.duringBuild` option defaults to `false`. When set to `true`, it updates Flatpak packages during system rebuild.
+- The `remotes` option defaults to including Flathub, the main repository for Flatpak applications.
 
 Be aware that while Flatpak packages are managed through NixOS, they operate in a somewhat separate environment. If you encounter issues with a Flatpak package:
 - First, check if the issue is related to NixOS configuration, such as missing portals or system dependencies.
diff --git a/nixos/modules/services/desktops/flatpak.nix b/nixos/modules/services/desktops/flatpak.nix
index a6040034b88f..93084e033e5c 100644
--- a/nixos/modules/services/desktops/flatpak.nix
+++ b/nixos/modules/services/desktops/flatpak.nix
@@ -118,7 +118,12 @@ in
             };
           }
         );
-        default = [ ];
+        default = [
+          {
+            name = "flathub";
+            url = "https://flathub.org/repo/flathub.flatpakrepo";
+          }
+        ];
         example = [
           {
             name = "flathub";
@@ -129,7 +134,7 @@ in
             url = "https://sdk.gnome.org/repo/flatpak/gnome-nightly.flatpakrepo";
           }
         ];
-        description = "List of Flatpak remotes to add.";
+        description = "List of Flatpak remotes to add. By default, includes Flathub.";
       };
     };
   };
