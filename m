From: "HurricanePootis" <hurricanepootis@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/plasma6: enable i2c with powerdevil
Date: Tue, 09 Jul 2024 23:16:31 +0000
Message-ID: <325966.patch.5adb5e81b535@nixpkgs.nixlore.dev>
In-Reply-To: <325966@nixpkgs.nixlore.dev>
References: <325966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325966/commits/5adb5e81b53582d56e27d5625658a44bd251dd8b
X-GitHub-Login: HurricanePootis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/desktop-managers/plasma6.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/services/desktop-managers/plasma6.nix b/nixos/modules/services/desktop-managers/plasma6.nix
index 01a5bfa1dee2..d7441f9ca608 100644
--- a/nixos/modules/services/desktop-managers/plasma6.nix
+++ b/nixos/modules/services/desktop-managers/plasma6.nix
@@ -202,6 +202,9 @@ in {
     # works for SOME people.
     environment.sessionVariables.KPACKAGE_DEP_RESOLVERS_PATH = "${kdePackages.frameworkintegration.out}/libexec/kf6/kpackagehandlers";
 
+    # Enable I2C for ddcutil support in powerdevil
+    hardware.i2c = mkIf config.powerManagement.enable { enable = true; };
+
     # Enable GTK applications to load SVG icons
     programs.gdk-pixbuf.modulePackages = [pkgs.librsvg];
 
