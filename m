From: "Maxwell Rupp" <gignsky@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/28] nixos/nufetch: suggested update to config-maker.nix
Date: Wed, 28 May 2025 15:48:52 +0000
Message-ID: <411780.patch.84bc631cff9b@nixpkgs.nixlore.dev>
In-Reply-To: <411780@nixpkgs.nixlore.dev>
References: <411780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411780/commits/84bc631cff9ba7f7fd63e5c6ece29a0565b488fd
X-GitHub-Login: gignsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Leah Amelia Chen <github@acc.pluie.me>
---
 .../programs/nufetch/lib/config-maker.nix     | 54 +++++++++----------
 1 file changed, 27 insertions(+), 27 deletions(-)

diff --git a/nixos/modules/programs/nufetch/lib/config-maker.nix b/nixos/modules/programs/nufetch/lib/config-maker.nix
index 2df65aeeffa2..64e097fecd6b 100644
--- a/nixos/modules/programs/nufetch/lib/config-maker.nix
+++ b/nixos/modules/programs/nufetch/lib/config-maker.nix
@@ -1,33 +1,33 @@
 { cfg, lib, ... }:
 let
   configLines = (
-    lib.filter (x: x != null) [
-      (if cfg.os then ''info "OS" distro'' else null)
-      (if cfg.host then ''info "Host" model'' else null)
-      (if cfg.kernel then ''info "Kernel" kernel'' else null)
-      (if cfg.uptime then ''info "Uptime" uptime'' else null)
-      (if cfg.packages then ''info "Packages" packages'' else null)
-      (if cfg.shell then ''info "Shell" shell'' else null)
-      (if cfg.resolution then ''info "Resolution" resolution'' else null)
-      (if cfg.de then ''info "DE" de'' else null)
-      (if cfg.wm then ''info "WM" wm'' else null)
-      (if cfg.wm_theme then ''info "WM Theme" wm_theme'' else null)
-      (if cfg.theme then ''info "Theme" theme'' else null)
-      (if cfg.icons then ''info "Icons" icons'' else null)
-      (if cfg.terminal then ''info "Terminal" term'' else null)
-      (if cfg.terminal_font then ''info "Terminal Font" term_font'' else null)
-      (if cfg.cpu then ''info "CPU" cpu'' else null)
-      (if cfg.gpu then ''info "GPU" gpu'' else null)
-      (if cfg.memory then ''info "Memory" memory'' else null)
-      (if cfg.cpu_usage then ''info "CPU Usage" cpu_usage'' else null)
-      (if cfg.disk then ''info "Disk" disk'' else null)
-      (if cfg.battery then ''info "Battery" battery'' else null)
-      (if cfg.font then ''info "Font" font'' else null)
-      (if cfg.song then ''info "Song" song'' else null)
-      (if cfg.local_ip then ''info "Local IP" local_ip'' else null)
-      (if cfg.public_ip then ''info "Public IP" public_ip'' else null)
-      (if cfg.users then ''info "Users" users'' else null)
-      (if cfg.birthday then ''info "Birthday" birthday'' else null)
+    [
+      (lib.optionalString cfg.os '' info "OS" distro\n'')
+      (lib.optionalString cfg.host '' info "Host" model\n'')
+      (lib.optionalString cfg.kernel '' info "Kernel" kernel\n'')
+      (lib.optionalString cfg.uptime '' info "Uptime" uptime\n'')
+      (lib.optionalString cfg.packages '' info "Packages" packages\n'')
+      (lib.optionalString cfg.shell ''  info "Shell" shell\n'')
+      (lib.optionalString cfg.resolution '' info "Resolution" resolution\n'')
+      (lib.optionalString cfg.de '' info "DE" de\n'')
+      (lib.optionalString cfg.wm '' info "WM" wm\n'')
+      (lib.optionalString cfg.wm_theme '' info "WM Theme"\n wm_theme null)
+      (lib.optionalString cfg.theme ''  info "Theme" theme\n'')
+      (lib.optionalString cfg.icons ''  info "Icons" icons\n'')
+      (lib.optionalString cfg.terminal '' info "Terminal" term\n'')
+      (lib.optionalString cfg.terminal_font ''  info "Terminal Font"\n term_font null)
+      (lib.optionalString cfg.cpu ''  info "CPU" cpu\n'')
+      (lib.optionalString cfg.gpu ''  info "GPU" gpu\n'')
+      (lib.optionalString cfg.memory '' info "Memory" memory\n'')
+      (lib.optionalString cfg.cpu_usage ''  info "CPU Usage"\n cpu_usage null)
+      (lib.optionalString cfg.disk '' info "Disk" disk\n'')
+      (lib.optionalString cfg.battery ''  info "Battery" battery\n'')
+      (lib.optionalString cfg.font '' info "Font" font\n'')
+      (lib.optionalString cfg.song '' info "Song" song\n'')
+      (lib.optionalString cfg.local_ip '' info "Local IP"\n local_ip null)
+      (lib.optionalString cfg.public_ip ''  info "Public IP"\n public_ip null)
+      (lib.optionalString cfg.users ''  info "Users" users\n'')
+      (lib.optionalString cfg.birthday '' info "Birthday" birthday\n'')
     ]
   );
   configConf = ''
