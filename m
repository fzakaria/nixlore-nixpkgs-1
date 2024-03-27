From: "Adam Chance" <6444703+drakon64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xivlauncher: Add GameMode support if GameMode is enabled
Date: Wed, 27 Mar 2024 15:48:44 +0000
Message-ID: <299524.patch.922e436f5bef@nixpkgs.nixlore.dev>
In-Reply-To: <299524@nixpkgs.nixlore.dev>
References: <299524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299524/commits/922e436f5befffd423d539d6eda2d190e9a5423c
X-GitHub-Login: drakon64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix           |  1 +
 nixos/modules/programs/xivlauncher.nix  | 18 ++++++++++++++++++
 pkgs/by-name/xi/xivlauncher/package.nix |  5 +++--
 3 files changed, 22 insertions(+), 2 deletions(-)
 create mode 100644 nixos/modules/programs/xivlauncher.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index d45675d2a392..72a4b43afae0 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -291,6 +291,7 @@
   ./programs/wshowkeys.nix
   ./programs/xfconf.nix
   ./programs/xfs_quota.nix
+  ./programs/xivlauncher.nix
   ./programs/xonsh.nix
   ./programs/xss-lock.nix
   ./programs/xwayland.nix
diff --git a/nixos/modules/programs/xivlauncher.nix b/nixos/modules/programs/xivlauncher.nix
new file mode 100644
index 000000000000..8a6b081497ef
--- /dev/null
+++ b/nixos/modules/programs/xivlauncher.nix
@@ -0,0 +1,18 @@
+{ config, pkgs, lib, ... }:
+
+with lib;
+
+let
+  cfg = config.programs.xivlauncher;
+  gamemodeCfg = config.programs.gamemode;
+in {
+  options.programs.xivlauncher = {
+    enable = mkEnableOption (lib.mdDoc "Custom launcher for FFXIV");
+  };
+
+  config = mkIf cfg.enable {
+    environment.systemPackages = [ pkgs.xivlauncher ];
+
+    nixpkgs.config.xivlauncher.useGamemode = (if gamemodeCfg.enable then true else false);
+  };
+}
diff --git a/pkgs/by-name/xi/xivlauncher/package.nix b/pkgs/by-name/xi/xivlauncher/package.nix
index cea9a6e32ecc..c0ad9421b03e 100644
--- a/pkgs/by-name/xi/xivlauncher/package.nix
+++ b/pkgs/by-name/xi/xivlauncher/package.nix
@@ -1,6 +1,7 @@
 { lib, buildDotnetModule, fetchFromGitHub, dotnetCorePackages, SDL2, libsecret, glib, gnutls, aria2, steam, gst_all_1
 , copyDesktopItems, makeDesktopItem, makeWrapper
-, useSteamRun ? true }:
+, useSteamRun ? true
+, useGamemode ? false}:
 
 let
   rev = "1.0.8";
@@ -41,7 +42,7 @@ in
 
     postFixup = lib.optionalString useSteamRun (let
       steam-run = (steam.override {
-        extraPkgs = pkgs: [ pkgs.libunwind ];
+        extraPkgs = pkgs: [ pkgs.libunwind ] ++ (if useGamemode then [ pkgs.gamemode ] else []);
         extraProfile = ''
           unset TZ
         '';
