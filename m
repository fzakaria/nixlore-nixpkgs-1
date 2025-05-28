From: "Maxwell Rupp" <gig@gignsky.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/28] nixos/nufetch: changed to use the mkEnableOption with // { default = true; } when needed
Date: Wed, 28 May 2025 15:48:56 +0000
Message-ID: <411780.patch.cfe205d6fbff@nixpkgs.nixlore.dev>
In-Reply-To: <411780@nixpkgs.nixlore.dev>
References: <411780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411780/commits/cfe205d6fbffb0874c14f29be4fa4e4fd7006509
X-GitHub-Login: gignsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/nufetch/nufetch.nix | 108 ++++++---------------
 1 file changed, 28 insertions(+), 80 deletions(-)

diff --git a/nixos/modules/programs/nufetch/nufetch.nix b/nixos/modules/programs/nufetch/nufetch.nix
index 6677dcbc368b..c32fa26e6358 100644
--- a/nixos/modules/programs/nufetch/nufetch.nix
+++ b/nixos/modules/programs/nufetch/nufetch.nix
@@ -32,142 +32,90 @@ in
       defaultText = "pkgs.nufetch-for-nixos-module";
       description = "Set version of nufetch package to use.";
     };
-    os = lib.mkOption {
-      type = types.bool;
-      default = true;
+    os = lib.mkEnableOption // { default = true; } {
       description = "Enable Neofetch OS information display.";
     };
-    host = lib.mkOption {
-      type = types.bool;
-      default = true;
+    host = lib.mkEnableOption // { default = true; } {
       description = "Enable Neofetch Host information display.";
     };
-    kernel = lib.mkOption {
-      type = types.bool;
-      default = true;
+    kernel = lib.mkEnableOption // { default = true; } {
       description = "Enable Neofetch Kernel information display.";
     };
-    uptime = lib.mkOption {
-      type = types.bool;
-      default = true;
+    uptime = lib.mkEnableOption // { default = true; } {
       description = "Enable Neofetch Uptime information display.";
     };
-    packages = lib.mkOption {
-      type = types.bool;
-      default = false;
+    packages = lib.mkEnableOption {
       description = "Enable Neofetch Packages information display.";
     };
-    shell = lib.mkOption {
-      type = types.bool;
-      default = true;
+    shell = lib.mkEnableOption // { default = true; } {
       description = "Enable Neofetch Shell information display.";
     };
-    resolution = lib.mkOption {
-      type = types.bool;
-      default = false;
+    resolution = lib.mkEnableOption {
       description = "Enable Neofetch Resolution information display.";
     };
-    de = lib.mkOption {
-      type = types.bool;
-      default = false;
+    de = lib.mkEnableOption {
       description = "Enable Neofetch Desktop Environment information display.";
     };
-    wm = lib.mkOption {
-      type = types.bool;
-      default = true;
+    wm = lib.mkEnableOption // { default = true; } {
       description = "Enable Neofetch Window Manager information display.";
     };
-    wm_theme = lib.mkOption {
-      type = types.bool;
-      default = false;
+    wm_theme = lib.mkEnableOption {
       description = "Enable Neofetch Window Manager Theme information display.";
     };
-    theme = lib.mkOption {
-      type = types.bool;
-      default = false;
+    theme = lib.mkEnableOption {
       description = "Enable Neofetch Theme information display.";
     };
-    icons = lib.mkOption {
-      type = types.bool;
-      default = false;
+    icons = lib.mkEnableOption {
       description = "Enable Neofetch Icons display.";
     };
-    terminal = lib.mkOption {
-      type = types.bool;
-      default = true;
+    terminal = lib.mkEnableOption // { default = true; } {
       description = "Enable Neofetch Terminal information display.";
     };
-    terminal_font = lib.mkOption {
-      type = types.bool;
-      default = false;
+    terminal_font = lib.mkEnableOption {
       description = "Enable Neofetch Terminal information display.";
     };
-    cpu = lib.mkOption {
-      type = types.bool;
-      default = true;
+    cpu = lib.mkEnableOption // { default = true; } {
       description = "Enable Neofetch CPU information display.";
     };
-    gpu = lib.mkOption {
-      type = types.bool;
-      default = true;
+    gpu = lib.mkEnableOption // { default = true; } {
       description = "Enable Neofetch GPU information display.";
     };
-    memory = lib.mkOption {
-      type = types.bool;
-      default = true;
+    memory = lib.mkEnableOption // { default = true; } {
       description = "Enable Neofetch Memory information display.";
     };
-    cpu_usage = lib.mkOption {
-      type = types.bool;
-      default = false;
+    cpu_usage = lib.mkEnableOption {
       description = "Enable Neofetch CPU Usage information display.";
     };
-    disk = lib.mkOption {
-      type = types.bool;
-      default = true;
+    disk = lib.mkEnableOption // { default = true; } {
       description = "Enable Neofetch Disk information display.";
     };
-    battery = lib.mkOption {
-      type = types.bool;
-      default = true;
+    battery = lib.mkEnableOption // { default = true; } {
       description = "Enable Neofetch Battery information display.";
     };
-    font = lib.mkOption {
-      type = types.bool;
-      default = false;
+    font = lib.mkEnableOption {
       description = "Enable Neofetch Font information display.";
     };
-    song = lib.mkOption {
-      type = types.bool;
-      default = false;
+    song = lib.mkEnableOption {
       description = "Enable Neofetch Song information display.";
     };
-    local_ip = lib.mkOption {
-      type = types.bool;
-      default = true;
+    local_ip = lib.mkEnableOption // { default = true; } {
       description = "Enable Neofetch Local IP information display.";
     };
-    public_ip = lib.mkOption {
-      type = types.bool;
-      default = false;
+    public_ip = lib.mkEnableOption {
       description = "Enable Neofetch Public IP information display.";
     };
-    users = lib.mkOption {
-      type = types.bool;
-      default = false;
+    users = lib.mkEnableOption {
       description = "Enable Neofetch Users information display.";
     };
-    birthday = lib.mkOption {
-      type = types.bool;
-      default = false;
+    birthday = lib.mkEnableOption {
       description = "Enable Neofetch Birthday information display.";
     };
-    extraPrintInfoFields = lib.mkOption {
+    extraPrintInfoFields = lib.mkEnableOption {
       type = types.str;
       default = "";
       description = "Extra config lines to append to the generated Neofetch config. Use a long string (e.g. '''') for multi-line content.";
     };
-    extraGenericFields = lib.mkOption {
+    extraGenericFields = lib.mkEnableOption {
       type = types.str;
       default = "";
       description = "Extra config lines to append to the generated Neofetch config. Use a long string (e.g. '''') for multi-line content.";
