From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/installer/plasma6: disable KDE PIM
Date: Thu, 19 Jun 2025 20:53:20 +0000
Message-ID: <418266.patch.a7a3457082bd@nixpkgs.nixlore.dev>
In-Reply-To: <418266@nixpkgs.nixlore.dev>
References: <418266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418266/commits/a7a3457082bd1c942a803e2b1043b4f694ad401c
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cd-dvd/installation-cd-graphical-calamares-plasma6.nix     | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/installer/cd-dvd/installation-cd-graphical-calamares-plasma6.nix b/nixos/modules/installer/cd-dvd/installation-cd-graphical-calamares-plasma6.nix
index d9fae053e771..90683fa088dc 100644
--- a/nixos/modules/installer/cd-dvd/installation-cd-graphical-calamares-plasma6.nix
+++ b/nixos/modules/installer/cd-dvd/installation-cd-graphical-calamares-plasma6.nix
@@ -31,6 +31,9 @@
     pkgs.kdePackages.plasma-workspace-wallpapers
   ];
 
+  # Avoid bundling an entire MariaDB installation on the ISO.
+  programs.kde-pim.enable = false;
+
   system.activationScripts.installerDesktop =
     let
 
