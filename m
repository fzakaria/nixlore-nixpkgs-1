From: "Maxwell Rupp" <gig@gignsky.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/28] nixos/nufetch: init module: added module details
Date: Wed, 28 May 2025 15:48:42 +0000
Message-ID: <411780.patch.d90ca937fa4e@nixpkgs.nixlore.dev>
In-Reply-To: <411780@nixpkgs.nixlore.dev>
References: <411780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411780/commits/d90ca937fa4e5cacf6bb834a26707121a0632e64
X-GitHub-Login: gignsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../programs/nufetch/lib/config-maker.nix     |  45 +++++
 nixos/modules/programs/nufetch/nufetch.nix    | 174 ++++++++++++++++++
 2 files changed, 219 insertions(+)
 create mode 100644 nixos/modules/programs/nufetch/lib/config-maker.nix
 create mode 100644 nixos/modules/programs/nufetch/nufetch.nix

diff --git a/nixos/modules/programs/nufetch/lib/config-maker.nix b/nixos/modules/programs/nufetch/lib/config-maker.nix
new file mode 100644
index 000000000000..d9bacd4dea4f
--- /dev/null
+++ b/nixos/modules/programs/nufetch/lib/config-maker.nix
@@ -0,0 +1,45 @@
+{ cfg, lib, ... }:
+let
+  configLines =
+    (lib.filter (x: x != null) [
+      (if cfg.os then ''info "OS" distro'' else null)
+      (if cfg.host then ''info "Host" model'' else null)
+      (if cfg.kernel then ''info "Kernel" kernel'' else null)
+      (if cfg.uptime then ''info "Uptime" uptime'' else null)
+      (if cfg.packages then ''info "Packages" packages'' else null)
+      (if cfg.shell then ''info "Shell" shell'' else null)
+      (if cfg.resolution then ''info "Resolution" resolution'' else null)
+      (if cfg.de then ''info "DE" de'' else null)
+      (if cfg.wm then ''info "WM" wm'' else null)
+      (if cfg.wm_theme then ''info "WM Theme" wm_theme'' else null)
+      (if cfg.theme then ''info "Theme" theme'' else null)
+      (if cfg.icons then ''info "Icons" icons'' else null)
+      (if cfg.terminal then ''info "Terminal" term'' else null)
+      (if cfg.terminal_font then ''info "Terminal Font" term_font'' else null)
+      (if cfg.cpu then ''info "CPU" cpu'' else null)
+      (if cfg.gpu then ''info "GPU" gpu'' else null)
+      (if cfg.memory then ''info "Memory" memory'' else null)
+      (if cfg.cpu_usage then ''info "CPU Usage" cpu_usage'' else null)
+      (if cfg.disk then ''info "Disk" disk'' else null)
+      (if cfg.battery then ''info "Battery" battery'' else null)
+      (if cfg.font then ''info "Font" font'' else null)
+      (if cfg.song then ''info "Song" song'' else null)
+      (if cfg.local_ip then ''info "Local IP" local_ip'' else null)
+      (if cfg.public_ip then ''info "Public IP" public_ip'' else null)
+      (if cfg.users then ''info "Users" users'' else null)
+      (if cfg.birthday then ''info "Birthday" birthday'' else null)
+    ]);
+  configConf = ''
+    print_info() {
+      info title
+      info underline
+      ${lib.concatStringsSep "\n  " configLines}
+      ${cfg.extraPrintInfoFields}
+      info cols
+    }
+    cpu_temp="C"
+    refresh_rate="on"
+    ${cfg.extraGenericFields}
+  '';
+in
+configConf
diff --git a/nixos/modules/programs/nufetch/nufetch.nix b/nixos/modules/programs/nufetch/nufetch.nix
new file mode 100644
index 000000000000..e7f88072e123
--- /dev/null
+++ b/nixos/modules/programs/nufetch/nufetch.nix
@@ -0,0 +1,174 @@
+{ pkgs, lib, config, ... }:
+
+with lib;
+
+let
+  cfg = config.programs.nufetch;
+  configFile = pkgs.writeText "nufetch.conf" (import ./lib/config-maker.nix { inherit cfg lib; });
+in {
+
+  config = mkIf config.programs.nufetch.enable {
+    environment.systemPackages = [
+      (pkgs.writeShellScriptBin "neofetch" ''
+        exec ${pkgs.nufetch-for-nixos-module}/bin/neofetch --config /etc/nufetch.conf "$@"
+      '')
+      (pkgs.writeShellScriptBin "nufetch" ''
+        exec ${pkgs.nufetch-for-nixos-module}/bin/neofetch --config /etc/nufetch.conf "$@"
+      '')
+      pkgs.nufetch-for-nixos-module
+    ];
+    environment.etc."nufetch.conf".source = configFile;
+  };
+
+  options.programs.nufetch = {
+    enable = mkEnableOption "Enable Neofetch with custom options, a command-line utility to display system information.";
+    package = mkOption {
+      type = types.package;
+      default = pkgs.nufetch-for-nixos-module;
+      defaultText = "pkgs.nufetch-for-nixos-module";
+      description = "Set version of nufetch package to use.";
+    };
+    os = mkOption {
+        type = types.bool;
+        default = true;
+        description = "Enable Neofetch OS information display.";
+      };
+      host = mkOption {
+        type = types.bool;
+        default = true;
+        description = "Enable Neofetch Host information display.";
+      };
+      kernel = mkOption {
+        type = types.bool;
+        default = true;
+        description = "Enable Neofetch Kernel information display.";
+      };
+      uptime = mkOption {
+        type = types.bool;
+        default = true;
+        description = "Enable Neofetch Uptime information display.";
+      };
+      packages = mkOption {
+        type = types.bool;
+        default = false;
+        description = "Enable Neofetch Packages information display.";
+      };
+      shell = mkOption {
+        type = types.bool;
+        default = true;
+        description = "Enable Neofetch Shell information display.";
+      };
+      resolution = mkOption {
+        type = types.bool;
+        default = false;
+        description = "Enable Neofetch Resolution information display.";
+      };
+      de = mkOption {
+        type = types.bool;
+        default = false;
+        description = "Enable Neofetch Desktop Environment information display.";
+      };
+      wm = mkOption {
+        type = types.bool;
+        default = true;
+        description = "Enable Neofetch Window Manager information display.";
+      };
+      wm_theme = mkOption {
+        type = types.bool;
+        default = false;
+        description = "Enable Neofetch Window Manager Theme information display.";
+      };
+      theme = mkOption {
+        type = types.bool;
+        default = false;
+        description = "Enable Neofetch Theme information display.";
+      };
+      icons = mkOption {
+        type = types.bool;
+        default = false;
+        description = "Enable Neofetch Icons display.";
+      };
+      terminal = mkOption {
+        type = types.bool;
+        default = true;
+        description = "Enable Neofetch Terminal information display.";
+      };
+      terminal_font = mkOption {
+        type = types.bool;
+        default = false;
+        description = "Enable Neofetch Terminal information display.";
+      };
+      cpu = mkOption {
+        type = types.bool;
+        default = true;
+        description = "Enable Neofetch CPU information display.";
+      };
+      gpu = mkOption {
+        type = types.bool;
+        default = true;
+        description = "Enable Neofetch GPU information display.";
+      };
+      memory = mkOption {
+        type = types.bool;
+        default = true;
+        description = "Enable Neofetch Memory information display.";
+      };
+      cpu_usage = mkOption {
+        type = types.bool;
+        default = false;
+        description = "Enable Neofetch CPU Usage information display.";
+      };
+      disk = mkOption {
+        type = types.bool;
+        default = true;
+        description = "Enable Neofetch Disk information display.";
+      };
+      battery = mkOption {
+        type = types.bool;
+        default = true;
+        description = "Enable Neofetch Battery information display.";
+      };
+      font = mkOption {
+        type = types.bool;
+        default = false;
+        description = "Enable Neofetch Font information display.";
+      };
+      song = mkOption {
+        type = types.bool;
+        default = false;
+        description = "Enable Neofetch Song information display.";
+      };
+      local_ip = mkOption {
+        type = types.bool;
+        default = true;
+        description = "Enable Neofetch Local IP information display.";
+      };
+      public_ip = mkOption {
+        type = types.bool;
+        default = false;
+        description = "Enable Neofetch Public IP information display.";
+      };
+      users = mkOption {
+        type = types.bool;
+        default = false;
+        description = "Enable Neofetch Users information display.";
+      };
+      birthday = mkOption {
+        type = types.bool;
+        default = false;
+        description = "Enable Neofetch Birthday information display.";
+      };
+      extraPrintInfoFields = mkOption {
+        type = types.str;
+        default = "";
+        description = "Extra config lines to append to the generated Neofetch config. Use a long string (e.g. '''') for multi-line content.";
+      };
+      extraGenericFields = mkOption {
+        type = types.str;
+        default = "";
+        description = "Extra config lines to append to the generated Neofetch config. Use a long string (e.g. '''') for multi-line content.";
+      };
+  };
+
+  meta.maintainers = with maintainers; [ gignsky ];
+}
\ No newline at end of file
