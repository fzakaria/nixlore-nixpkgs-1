From: "Enrico Stemmer" <enrico@h3rmt.zip>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hyprshell: update description and platforms
Date: Tue, 24 Jun 2025 23:42:23 +0000
Message-ID: <419717.patch.be3ad66d60fa@nixpkgs.nixlore.dev>
In-Reply-To: <419717@nixpkgs.nixlore.dev>
References: <419717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419717/commits/be3ad66d60fa3cded3be51c4862908a58ba75d91
X-GitHub-Login: H3rmt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyprshell/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/hy/hyprshell/package.nix b/pkgs/by-name/hy/hyprshell/package.nix
index cee96100e937..24c7bc6544d8 100644
--- a/pkgs/by-name/hy/hyprshell/package.nix
+++ b/pkgs/by-name/hy/hyprshell/package.nix
@@ -4,7 +4,9 @@
   fetchFromGitHub,
   pkg-config,
   wrapGAppsHook4,
+  gtk4,
   gtk4-layer-shell,
+  hyprland,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -27,15 +29,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   buildInputs = [
+    gtk4
     gtk4-layer-shell
   ];
 
   meta = {
-    description = "CLI/GUI that allows switching between windows in Hyprland";
+    description = "Modern GTK4-based window switcher and application launcher for Hyprland";
     mainProgram = "hyprshell";
     homepage = "https://github.com/H3rmt/hyprshell";
     license = lib.licenses.mit;
-    platforms = lib.platforms.linux;
+    platforms = hyprland.meta.platforms;
     maintainers = with lib.maintainers; [ arminius-smh ];
   };
 })
