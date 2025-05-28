From: "Maxwell Rupp" <gig@gignsky.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/28] formatter: ran nix fmt
Date: Wed, 28 May 2025 15:49:06 +0000
Message-ID: <411780.patch.2ea89357ff1c@nixpkgs.nixlore.dev>
In-Reply-To: <411780@nixpkgs.nixlore.dev>
References: <411780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411780/commits/2ea89357ff1cc5711ffc7bb290b982219c3744de
X-GitHub-Login: gignsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../programs/nufetch/lib/config-maker.nix     | 58 +++++++++----------
 nixos/modules/programs/nufetch/nufetch.nix    |  7 ++-
 2 files changed, 34 insertions(+), 31 deletions(-)

diff --git a/nixos/modules/programs/nufetch/lib/config-maker.nix b/nixos/modules/programs/nufetch/lib/config-maker.nix
index 4330ee1c69da..c92136e27ad0 100644
--- a/nixos/modules/programs/nufetch/lib/config-maker.nix
+++ b/nixos/modules/programs/nufetch/lib/config-maker.nix
@@ -1,35 +1,33 @@
 { cfg, lib, ... }:
 let
-  configLines = (
-    [
-      (lib.optionalString cfg.os '' info "OS" distro\n'')
-      (lib.optionalString cfg.host '' info "Host" model\n'')
-      (lib.optionalString cfg.kernel '' info "Kernel" kernel\n'')
-      (lib.optionalString cfg.uptime '' info "Uptime" uptime\n'')
-      (lib.optionalString cfg.packages '' info "Packages" packages\n'')
-      (lib.optionalString cfg.shell ''  info "Shell" shell\n'')
-      (lib.optionalString cfg.resolution '' info "Resolution" resolution\n'')
-      (lib.optionalString cfg.de '' info "DE" de\n'')
-      (lib.optionalString cfg.wm '' info "WM" wm\n'')
-      (lib.optionalString cfg.wm_theme '' info "WM Theme" wm_theme\n'')
-      (lib.optionalString cfg.theme ''  info "Theme" theme\n'')
-      (lib.optionalString cfg.icons ''  info "Icons" icons\n'')
-      (lib.optionalString cfg.terminal '' info "Terminal" term\n'')
-      (lib.optionalString cfg.terminal_font ''  info "Terminal Font" term_font\n'')
-      (lib.optionalString cfg.cpu ''  info "CPU" cpu\n'')
-      (lib.optionalString cfg.gpu ''  info "GPU" gpu\n'')
-      (lib.optionalString cfg.memory '' info "Memory" memory\n'')
-      (lib.optionalString cfg.cpu_usage ''  info "CPU Usage" cpu_usage\n'')
-      (lib.optionalString cfg.disk '' info "Disk" disk\n'')
-      (lib.optionalString cfg.battery ''  info "Battery" battery\n'')
-      (lib.optionalString cfg.font '' info "Font" font\n'')
-      (lib.optionalString cfg.song '' info "Song" song\n'')
-      (lib.optionalString cfg.local_ip '' info "Local IP" local_ip\n'')
-      (lib.optionalString cfg.public_ip ''  info "Public IP" public_ip\n'')
-      (lib.optionalString cfg.users ''  info "Users" users\n'')
-      (lib.optionalString cfg.birthday '' info "Birthday" birthday\n'')
-    ]
-  );
+  configLines = ([
+    (lib.optionalString cfg.os ''info "OS" distro\n'')
+    (lib.optionalString cfg.host ''info "Host" model\n'')
+    (lib.optionalString cfg.kernel ''info "Kernel" kernel\n'')
+    (lib.optionalString cfg.uptime ''info "Uptime" uptime\n'')
+    (lib.optionalString cfg.packages ''info "Packages" packages\n'')
+    (lib.optionalString cfg.shell ''info "Shell" shell\n'')
+    (lib.optionalString cfg.resolution ''info "Resolution" resolution\n'')
+    (lib.optionalString cfg.de ''info "DE" de\n'')
+    (lib.optionalString cfg.wm ''info "WM" wm\n'')
+    (lib.optionalString cfg.wm_theme ''info "WM Theme" wm_theme\n'')
+    (lib.optionalString cfg.theme ''info "Theme" theme\n'')
+    (lib.optionalString cfg.icons ''info "Icons" icons\n'')
+    (lib.optionalString cfg.terminal ''info "Terminal" term\n'')
+    (lib.optionalString cfg.terminal_font ''info "Terminal Font" term_font\n'')
+    (lib.optionalString cfg.cpu ''info "CPU" cpu\n'')
+    (lib.optionalString cfg.gpu ''info "GPU" gpu\n'')
+    (lib.optionalString cfg.memory ''info "Memory" memory\n'')
+    (lib.optionalString cfg.cpu_usage ''info "CPU Usage" cpu_usage\n'')
+    (lib.optionalString cfg.disk ''info "Disk" disk\n'')
+    (lib.optionalString cfg.battery ''info "Battery" battery\n'')
+    (lib.optionalString cfg.font ''info "Font" font\n'')
+    (lib.optionalString cfg.song ''info "Song" song\n'')
+    (lib.optionalString cfg.local_ip ''info "Local IP" local_ip\n'')
+    (lib.optionalString cfg.public_ip ''info "Public IP" public_ip\n'')
+    (lib.optionalString cfg.users ''info "Users" users\n'')
+    (lib.optionalString cfg.birthday ''info "Birthday" birthday\n'')
+  ]);
   configConf = ''
     print_info() {
       info title
diff --git a/nixos/modules/programs/nufetch/nufetch.nix b/nixos/modules/programs/nufetch/nufetch.nix
index d946e11d51dd..62cf3486cfa0 100644
--- a/nixos/modules/programs/nufetch/nufetch.nix
+++ b/nixos/modules/programs/nufetch/nufetch.nix
@@ -9,7 +9,12 @@
 
 let
   nufetchForNixosModule = import ./package.nix {
-    inherit lib stdenv pkgs nixosTests;
+    inherit
+      lib
+      stdenv
+      pkgs
+      nixosTests
+      ;
   };
   cfg = config.programs.nufetch;
   configFile = pkgs.writeText "nufetch.conf" (import ./lib/config-maker.nix { inherit cfg lib; });
