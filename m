From: "Maxwell Rupp" <gig@gignsky.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/28] nixos/nufetch: fixed syntax bugs
Date: Wed, 28 May 2025 15:49:01 +0000
Message-ID: <411780.patch.aa0767cc85fd@nixpkgs.nixlore.dev>
In-Reply-To: <411780@nixpkgs.nixlore.dev>
References: <411780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411780/commits/aa0767cc85fd47340fba5a20b91d061bef0f2a95
X-GitHub-Login: gignsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../programs/nufetch/lib/config-maker.nix     | 10 ++---
 nixos/modules/programs/nufetch/nufetch.nix    | 43 ++++++++++++-------
 2 files changed, 33 insertions(+), 20 deletions(-)

diff --git a/nixos/modules/programs/nufetch/lib/config-maker.nix b/nixos/modules/programs/nufetch/lib/config-maker.nix
index fe3c64228b6e..4330ee1c69da 100644
--- a/nixos/modules/programs/nufetch/lib/config-maker.nix
+++ b/nixos/modules/programs/nufetch/lib/config-maker.nix
@@ -11,21 +11,21 @@ let
       (lib.optionalString cfg.resolution '' info "Resolution" resolution\n'')
       (lib.optionalString cfg.de '' info "DE" de\n'')
       (lib.optionalString cfg.wm '' info "WM" wm\n'')
-      (lib.optionalString cfg.wm_theme '' info "WM Theme"\n wm_theme null)
+      (lib.optionalString cfg.wm_theme '' info "WM Theme" wm_theme\n'')
       (lib.optionalString cfg.theme ''  info "Theme" theme\n'')
       (lib.optionalString cfg.icons ''  info "Icons" icons\n'')
       (lib.optionalString cfg.terminal '' info "Terminal" term\n'')
-      (lib.optionalString cfg.terminal_font ''  info "Terminal Font"\n term_font null)
+      (lib.optionalString cfg.terminal_font ''  info "Terminal Font" term_font\n'')
       (lib.optionalString cfg.cpu ''  info "CPU" cpu\n'')
       (lib.optionalString cfg.gpu ''  info "GPU" gpu\n'')
       (lib.optionalString cfg.memory '' info "Memory" memory\n'')
-      (lib.optionalString cfg.cpu_usage ''  info "CPU Usage"\n cpu_usage null)
+      (lib.optionalString cfg.cpu_usage ''  info "CPU Usage" cpu_usage\n'')
       (lib.optionalString cfg.disk '' info "Disk" disk\n'')
       (lib.optionalString cfg.battery ''  info "Battery" battery\n'')
       (lib.optionalString cfg.font '' info "Font" font\n'')
       (lib.optionalString cfg.song '' info "Song" song\n'')
-      (lib.optionalString cfg.local_ip '' info "Local IP"\n local_ip null)
-      (lib.optionalString cfg.public_ip ''  info "Public IP"\n public_ip null)
+      (lib.optionalString cfg.local_ip '' info "Local IP" local_ip\n'')
+      (lib.optionalString cfg.public_ip ''  info "Public IP" public_ip\n'')
       (lib.optionalString cfg.users ''  info "Users" users\n'')
       (lib.optionalString cfg.birthday '' info "Birthday" birthday\n'')
     ]
diff --git a/nixos/modules/programs/nufetch/nufetch.nix b/nixos/modules/programs/nufetch/nufetch.nix
index 53efdcbc24e6..167cf8afa412 100644
--- a/nixos/modules/programs/nufetch/nufetch.nix
+++ b/nixos/modules/programs/nufetch/nufetch.nix
@@ -32,22 +32,27 @@ in
       defaultText = "pkgs.nufetch-for-nixos-module";
       description = "Set version of nufetch package to use.";
     };
-    os = lib.mkEnableOption // { default = true; } {
+    os = lib.mkEnableOption {
+      default = true;
       description = "Enable Neofetch OS information display.";
     };
-    host = lib.mkEnableOption // { default = true; } {
+    host = lib.mkEnableOption {
+      default = true;
       description = "Enable Neofetch Host information display.";
     };
-    kernel = lib.mkEnableOption // { default = true; } {
+    kernel = lib.mkEnableOption {
+      default = true;
       description = "Enable Neofetch Kernel information display.";
     };
-    uptime = lib.mkEnableOption // { default = true; } {
+    uptime = lib.mkEnableOption {
+      default = true;
       description = "Enable Neofetch Uptime information display.";
     };
     packages = lib.mkEnableOption {
       description = "Enable Neofetch Packages information display.";
     };
-    shell = lib.mkEnableOption // { default = true; } {
+    shell = lib.mkEnableOption {
+      default = true;
       description = "Enable Neofetch Shell information display.";
     };
     resolution = lib.mkEnableOption {
@@ -56,7 +61,8 @@ in
     de = lib.mkEnableOption {
       description = "Enable Neofetch Desktop Environment information display.";
     };
-    wm = lib.mkEnableOption // { default = true; } {
+    wm = lib.mkEnableOption {
+      default = true;
       description = "Enable Neofetch Window Manager information display.";
     };
     wm_theme = lib.mkEnableOption {
@@ -68,28 +74,34 @@ in
     icons = lib.mkEnableOption {
       description = "Enable Neofetch Icons display.";
     };
-    terminal = lib.mkEnableOption // { default = true; } {
+    terminal = lib.mkEnableOption {
+      default = true;
       description = "Enable Neofetch Terminal information display.";
     };
     terminal_font = lib.mkEnableOption {
       description = "Enable Neofetch Terminal information display.";
     };
-    cpu = lib.mkEnableOption // { default = true; } {
+    cpu = lib.mkEnableOption {
+      default = true;
       description = "Enable Neofetch CPU information display.";
     };
-    gpu = lib.mkEnableOption // { default = true; } {
+    gpu = lib.mkEnableOption {
+      default = true;
       description = "Enable Neofetch GPU information display.";
     };
-    memory = lib.mkEnableOption // { default = true; } {
+    memory = lib.mkEnableOption {
+      default = true;
       description = "Enable Neofetch Memory information display.";
     };
     cpu_usage = lib.mkEnableOption {
       description = "Enable Neofetch CPU Usage information display.";
     };
-    disk = lib.mkEnableOption // { default = true; } {
+    disk = lib.mkEnableOption {
+      default = true;
       description = "Enable Neofetch Disk information display.";
     };
-    battery = lib.mkEnableOption // { default = true; } {
+    battery = lib.mkEnableOption {
+      default = true;
       description = "Enable Neofetch Battery information display.";
     };
     font = lib.mkEnableOption {
@@ -98,7 +110,8 @@ in
     song = lib.mkEnableOption {
       description = "Enable Neofetch Song information display.";
     };
-    local_ip = lib.mkEnableOption // { default = true; } {
+    local_ip = lib.mkEnableOption {
+      default = true;
       description = "Enable Neofetch Local IP information display.";
     };
     public_ip = lib.mkEnableOption {
@@ -111,12 +124,12 @@ in
       description = "Enable Neofetch Birthday information display.";
     };
     extraPrintInfoFields = lib.mkOption {
-      type = types.str;
+      type = lib.types.str;
       default = "";
       description = "Extra config lines to append to the generated Neofetch config. Use a long string (e.g. '''') for multi-line content.";
     };
     extraGenericFields = lib.mkOption {
-      type = types.str;
+      type = lib.types.str;
       default = "";
       description = "Extra config lines to append to the generated Neofetch config. Use a long string (e.g. '''') for multi-line content.";
     };
