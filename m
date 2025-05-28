From: "Maxwell Rupp" <gig@gignsky.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/28] formatting: output of `nix fmt` command
Date: Wed, 28 May 2025 15:48:48 +0000
Message-ID: <411780.patch.308fb63469a6@nixpkgs.nixlore.dev>
In-Reply-To: <411780@nixpkgs.nixlore.dev>
References: <411780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411780/commits/308fb63469a61e40c1d9ae7e1dde9045e0ba7047
X-GitHub-Login: gignsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ran nix fmt on all files and these are the changes it outputted
---
 maintainers/maintainer-list.nix               |  10 +-
 .../programs/nufetch/lib/config-maker.nix     |   7 +-
 nixos/modules/programs/nufetch/nufetch.nix    | 290 +++++++++---------
 nixos/tests/nufetch.nix                       |  31 +-
 .../nu/nufetch-for-nixos-module/package.nix   |  13 +-
 5 files changed, 180 insertions(+), 171 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 4cfb5b115e96..760304d4d2ce 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -9091,11 +9091,11 @@
     keys = [ { fingerprint = "21DF 8034 B212 EDFF 9F19  9C19 F65B 7583 7ABF D019"; } ];
   };
   gignsky = {
-     name = "Maxwell Rupp";
-     email = "gig@gignsky.com";
-     github = "gignsky";
-     githubId = 13265812;
-   };
+    name = "Maxwell Rupp";
+    email = "gig@gignsky.com";
+    github = "gignsky";
+    githubId = 13265812;
+  };
   gila = {
     email = "jeffry.molanus@gmail.com";
     github = "gila";
diff --git a/nixos/modules/programs/nufetch/lib/config-maker.nix b/nixos/modules/programs/nufetch/lib/config-maker.nix
index d9bacd4dea4f..2df65aeeffa2 100644
--- a/nixos/modules/programs/nufetch/lib/config-maker.nix
+++ b/nixos/modules/programs/nufetch/lib/config-maker.nix
@@ -1,7 +1,7 @@
 { cfg, lib, ... }:
 let
-  configLines =
-    (lib.filter (x: x != null) [
+  configLines = (
+    lib.filter (x: x != null) [
       (if cfg.os then ''info "OS" distro'' else null)
       (if cfg.host then ''info "Host" model'' else null)
       (if cfg.kernel then ''info "Kernel" kernel'' else null)
@@ -28,7 +28,8 @@ let
       (if cfg.public_ip then ''info "Public IP" public_ip'' else null)
       (if cfg.users then ''info "Users" users'' else null)
       (if cfg.birthday then ''info "Birthday" birthday'' else null)
-    ]);
+    ]
+  );
   configConf = ''
     print_info() {
       info title
diff --git a/nixos/modules/programs/nufetch/nufetch.nix b/nixos/modules/programs/nufetch/nufetch.nix
index e7f88072e123..8cbfaa9a318a 100644
--- a/nixos/modules/programs/nufetch/nufetch.nix
+++ b/nixos/modules/programs/nufetch/nufetch.nix
@@ -1,11 +1,17 @@
-{ pkgs, lib, config, ... }:
+{
+  pkgs,
+  lib,
+  config,
+  ...
+}:
 
 with lib;
 
 let
   cfg = config.programs.nufetch;
   configFile = pkgs.writeText "nufetch.conf" (import ./lib/config-maker.nix { inherit cfg lib; });
-in {
+in
+{
 
   config = mkIf config.programs.nufetch.enable {
     environment.systemPackages = [
@@ -29,146 +35,146 @@ in {
       description = "Set version of nufetch package to use.";
     };
     os = mkOption {
-        type = types.bool;
-        default = true;
-        description = "Enable Neofetch OS information display.";
-      };
-      host = mkOption {
-        type = types.bool;
-        default = true;
-        description = "Enable Neofetch Host information display.";
-      };
-      kernel = mkOption {
-        type = types.bool;
-        default = true;
-        description = "Enable Neofetch Kernel information display.";
-      };
-      uptime = mkOption {
-        type = types.bool;
-        default = true;
-        description = "Enable Neofetch Uptime information display.";
-      };
-      packages = mkOption {
-        type = types.bool;
-        default = false;
-        description = "Enable Neofetch Packages information display.";
-      };
-      shell = mkOption {
-        type = types.bool;
-        default = true;
-        description = "Enable Neofetch Shell information display.";
-      };
-      resolution = mkOption {
-        type = types.bool;
-        default = false;
-        description = "Enable Neofetch Resolution information display.";
-      };
-      de = mkOption {
-        type = types.bool;
-        default = false;
-        description = "Enable Neofetch Desktop Environment information display.";
-      };
-      wm = mkOption {
-        type = types.bool;
-        default = true;
-        description = "Enable Neofetch Window Manager information display.";
-      };
-      wm_theme = mkOption {
-        type = types.bool;
-        default = false;
-        description = "Enable Neofetch Window Manager Theme information display.";
-      };
-      theme = mkOption {
-        type = types.bool;
-        default = false;
-        description = "Enable Neofetch Theme information display.";
-      };
-      icons = mkOption {
-        type = types.bool;
-        default = false;
-        description = "Enable Neofetch Icons display.";
-      };
-      terminal = mkOption {
-        type = types.bool;
-        default = true;
-        description = "Enable Neofetch Terminal information display.";
-      };
-      terminal_font = mkOption {
-        type = types.bool;
-        default = false;
-        description = "Enable Neofetch Terminal information display.";
-      };
-      cpu = mkOption {
-        type = types.bool;
-        default = true;
-        description = "Enable Neofetch CPU information display.";
-      };
-      gpu = mkOption {
-        type = types.bool;
-        default = true;
-        description = "Enable Neofetch GPU information display.";
-      };
-      memory = mkOption {
-        type = types.bool;
-        default = true;
-        description = "Enable Neofetch Memory information display.";
-      };
-      cpu_usage = mkOption {
-        type = types.bool;
-        default = false;
-        description = "Enable Neofetch CPU Usage information display.";
-      };
-      disk = mkOption {
-        type = types.bool;
-        default = true;
-        description = "Enable Neofetch Disk information display.";
-      };
-      battery = mkOption {
-        type = types.bool;
-        default = true;
-        description = "Enable Neofetch Battery information display.";
-      };
-      font = mkOption {
-        type = types.bool;
-        default = false;
-        description = "Enable Neofetch Font information display.";
-      };
-      song = mkOption {
-        type = types.bool;
-        default = false;
-        description = "Enable Neofetch Song information display.";
-      };
-      local_ip = mkOption {
-        type = types.bool;
-        default = true;
-        description = "Enable Neofetch Local IP information display.";
-      };
-      public_ip = mkOption {
-        type = types.bool;
-        default = false;
-        description = "Enable Neofetch Public IP information display.";
-      };
-      users = mkOption {
-        type = types.bool;
-        default = false;
-        description = "Enable Neofetch Users information display.";
-      };
-      birthday = mkOption {
-        type = types.bool;
-        default = false;
-        description = "Enable Neofetch Birthday information display.";
-      };
-      extraPrintInfoFields = mkOption {
-        type = types.str;
-        default = "";
-        description = "Extra config lines to append to the generated Neofetch config. Use a long string (e.g. '''') for multi-line content.";
-      };
-      extraGenericFields = mkOption {
-        type = types.str;
-        default = "";
-        description = "Extra config lines to append to the generated Neofetch config. Use a long string (e.g. '''') for multi-line content.";
-      };
+      type = types.bool;
+      default = true;
+      description = "Enable Neofetch OS information display.";
+    };
+    host = mkOption {
+      type = types.bool;
+      default = true;
+      description = "Enable Neofetch Host information display.";
+    };
+    kernel = mkOption {
+      type = types.bool;
+      default = true;
+      description = "Enable Neofetch Kernel information display.";
+    };
+    uptime = mkOption {
+      type = types.bool;
+      default = true;
+      description = "Enable Neofetch Uptime information display.";
+    };
+    packages = mkOption {
+      type = types.bool;
+      default = false;
+      description = "Enable Neofetch Packages information display.";
+    };
+    shell = mkOption {
+      type = types.bool;
+      default = true;
+      description = "Enable Neofetch Shell information display.";
+    };
+    resolution = mkOption {
+      type = types.bool;
+      default = false;
+      description = "Enable Neofetch Resolution information display.";
+    };
+    de = mkOption {
+      type = types.bool;
+      default = false;
+      description = "Enable Neofetch Desktop Environment information display.";
+    };
+    wm = mkOption {
+      type = types.bool;
+      default = true;
+      description = "Enable Neofetch Window Manager information display.";
+    };
+    wm_theme = mkOption {
+      type = types.bool;
+      default = false;
+      description = "Enable Neofetch Window Manager Theme information display.";
+    };
+    theme = mkOption {
+      type = types.bool;
+      default = false;
+      description = "Enable Neofetch Theme information display.";
+    };
+    icons = mkOption {
+      type = types.bool;
+      default = false;
+      description = "Enable Neofetch Icons display.";
+    };
+    terminal = mkOption {
+      type = types.bool;
+      default = true;
+      description = "Enable Neofetch Terminal information display.";
+    };
+    terminal_font = mkOption {
+      type = types.bool;
+      default = false;
+      description = "Enable Neofetch Terminal information display.";
+    };
+    cpu = mkOption {
+      type = types.bool;
+      default = true;
+      description = "Enable Neofetch CPU information display.";
+    };
+    gpu = mkOption {
+      type = types.bool;
+      default = true;
+      description = "Enable Neofetch GPU information display.";
+    };
+    memory = mkOption {
+      type = types.bool;
+      default = true;
+      description = "Enable Neofetch Memory information display.";
+    };
+    cpu_usage = mkOption {
+      type = types.bool;
+      default = false;
+      description = "Enable Neofetch CPU Usage information display.";
+    };
+    disk = mkOption {
+      type = types.bool;
+      default = true;
+      description = "Enable Neofetch Disk information display.";
+    };
+    battery = mkOption {
+      type = types.bool;
+      default = true;
+      description = "Enable Neofetch Battery information display.";
+    };
+    font = mkOption {
+      type = types.bool;
+      default = false;
+      description = "Enable Neofetch Font information display.";
+    };
+    song = mkOption {
+      type = types.bool;
+      default = false;
+      description = "Enable Neofetch Song information display.";
+    };
+    local_ip = mkOption {
+      type = types.bool;
+      default = true;
+      description = "Enable Neofetch Local IP information display.";
+    };
+    public_ip = mkOption {
+      type = types.bool;
+      default = false;
+      description = "Enable Neofetch Public IP information display.";
+    };
+    users = mkOption {
+      type = types.bool;
+      default = false;
+      description = "Enable Neofetch Users information display.";
+    };
+    birthday = mkOption {
+      type = types.bool;
+      default = false;
+      description = "Enable Neofetch Birthday information display.";
+    };
+    extraPrintInfoFields = mkOption {
+      type = types.str;
+      default = "";
+      description = "Extra config lines to append to the generated Neofetch config. Use a long string (e.g. '''') for multi-line content.";
+    };
+    extraGenericFields = mkOption {
+      type = types.str;
+      default = "";
+      description = "Extra config lines to append to the generated Neofetch config. Use a long string (e.g. '''') for multi-line content.";
+    };
   };
 
   meta.maintainers = with maintainers; [ gignsky ];
-}
\ No newline at end of file
+}
diff --git a/nixos/tests/nufetch.nix b/nixos/tests/nufetch.nix
index a14dffaa6940..b5f956fa5a63 100644
--- a/nixos/tests/nufetch.nix
+++ b/nixos/tests/nufetch.nix
@@ -4,22 +4,23 @@
   meta = with pkgs.lib.maintainers; {
     maintainers = [ gignsky ];
   };
-  nodes.machine = { ... }: {
-    environment.systemPackages = [];
-    programs.nufetch.enable = true;
-    virtualisation.memorySize = 512;
-  };
+  nodes.machine =
+    { ... }:
+    {
+      environment.systemPackages = [ ];
+      programs.nufetch.enable = true;
+      virtualisation.memorySize = 512;
+    };
 
-  testScript =
-    ''
-      start_all()
+  testScript = ''
+    start_all()
 
-      machine.wait_for_unit("multi-user.target")
+    machine.wait_for_unit("multi-user.target")
 
-      nufetch_output = machine.succeed("nufetch")
-      machine.log(nufetch_output)
+    nufetch_output = machine.succeed("nufetch")
+    machine.log(nufetch_output)
 
-      neofetch_output = machine.succeed("neofetch")
-      machine.log(neofetch_output)
-    '';
-}
\ No newline at end of file
+    neofetch_output = machine.succeed("neofetch")
+    machine.log(neofetch_output)
+  '';
+}
diff --git a/pkgs/by-name/nu/nufetch-for-nixos-module/package.nix b/pkgs/by-name/nu/nufetch-for-nixos-module/package.nix
index 53073fbdea5d..e2d7df8aaba3 100644
--- a/pkgs/by-name/nu/nufetch-for-nixos-module/package.nix
+++ b/pkgs/by-name/nu/nufetch-for-nixos-module/package.nix
@@ -1,8 +1,9 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, pkgs
-, nixosTests
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  pkgs,
+  nixosTests,
 }:
 
 let
@@ -16,7 +17,7 @@ let
   overlay = import "${src}/nix/overlays/neofetch-patch-nixos-module.nix";
   patchedPkgs = import pkgs.path {
     inherit (pkgs) system config;
-    overlays = pkgs.overlays or [] ++ [ overlay ];
+    overlays = pkgs.overlays or [ ] ++ [ overlay ];
   };
 
   realPkg = import "${src}/default.nix" { pkgs = patchedPkgs; };
