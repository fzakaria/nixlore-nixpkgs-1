From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] nixosTests.miracle-wm: Update alacritty config format, switch to pkgs.formats
Date: Sat, 18 Jan 2025 19:38:33 +0000
Message-ID: <374873.patch.d3e2f73277c6@nixpkgs.nixlore.dev>
In-Reply-To: <374873@nixpkgs.nixlore.dev>
References: <374873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374873/commits/d3e2f73277c69a3bb0d4d1e086b4ee0fb53ea988
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/miracle-wm.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/miracle-wm.nix b/nixos/tests/miracle-wm.nix
index 2bb62222b22a..96df8bb434b6 100644
--- a/nixos/tests/miracle-wm.nix
+++ b/nixos/tests/miracle-wm.nix
@@ -59,7 +59,7 @@
         ];
 
         # To help with OCR
-        etc."xdg/foot/foot.ini".text = lib.generators.toINI { } {
+        etc."xdg/foot/foot.ini".source = (pkgs.formats.ini { }).generate "foot.ini" {
           main = {
             font = "inconsolata:size=16";
           };
@@ -69,7 +69,7 @@
             regular2 = foreground;
           };
         };
-        etc."xdg/alacritty/alacritty.yml".text = lib.generators.toYAML { } {
+        etc."xdg/alacritty/alacritty.toml".source = (pkgs.formats.toml { }).generate "alacritty.toml" {
           font = rec {
             normal.family = "Inconsolata";
             bold.family = normal.family;
