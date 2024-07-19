From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] treewide: only pass string args to lib.mkEnableOption
Date: Fri, 19 Jul 2024 17:22:54 +0000
Message-ID: <328486.patch.2f1579b2b975@nixpkgs.nixlore.dev>
In-Reply-To: <328486@nixpkgs.nixlore.dev>
References: <328486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328486/commits/2f1579b2b975841eea173e8f16366f0632059799
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/regreet.nix          | 2 +-
 nixos/modules/programs/wayland/hyprland.nix | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/programs/regreet.nix b/nixos/modules/programs/regreet.nix
index 0db1f59e5912..14ddcc3e5fbb 100644
--- a/nixos/modules/programs/regreet.nix
+++ b/nixos/modules/programs/regreet.nix
@@ -9,7 +9,7 @@ let
 in
 {
   options.programs.regreet = {
-    enable = lib.mkEnableOption null // {
+    enable = lib.mkEnableOption "" // {
       description = ''
         Enable ReGreet, a clean and customizable greeter for greetd.
 
diff --git a/nixos/modules/programs/wayland/hyprland.nix b/nixos/modules/programs/wayland/hyprland.nix
index 6e69c1730e57..5af6ee43f675 100644
--- a/nixos/modules/programs/wayland/hyprland.nix
+++ b/nixos/modules/programs/wayland/hyprland.nix
@@ -37,7 +37,7 @@ in
 
     xwayland.enable = lib.mkEnableOption "XWayland" // { default = true; };
 
-    systemd.setPath.enable = lib.mkEnableOption null // {
+    systemd.setPath.enable = lib.mkEnableOption "" // {
       default = lib.versionOlder cfg.package.version "0.41.2";
       defaultText = lib.literalExpression ''lib.versionOlder cfg.package.version "0.41.2"'';
       example = false;
