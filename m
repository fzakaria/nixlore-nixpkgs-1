From: "Yarny0" <41838844+Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] nixos/hylafax: add `package` option
Date: Fri, 24 Jan 2025 15:20:21 +0000
Message-ID: <376418.patch.39003ad9d710@nixpkgs.nixlore.dev>
In-Reply-To: <376418@nixpkgs.nixlore.dev>
References: <376418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376418/commits/39003ad9d710b302376ba9d201a495a1e32676ae
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/hylafax/default.nix | 2 +-
 nixos/modules/services/networking/hylafax/options.nix | 3 +++
 nixos/modules/services/networking/hylafax/spool.sh    | 4 ++--
 nixos/modules/services/networking/hylafax/systemd.nix | 8 ++++----
 4 files changed, 10 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/services/networking/hylafax/default.nix b/nixos/modules/services/networking/hylafax/default.nix
index 9880612c73ae..b84d5ecfbb80 100644
--- a/nixos/modules/services/networking/hylafax/default.nix
+++ b/nixos/modules/services/networking/hylafax/default.nix
@@ -13,7 +13,7 @@
   ];
 
   config = lib.modules.mkIf config.services.hylafax.enable {
-    environment.systemPackages = [ pkgs.hylafaxplus ];
+    environment.systemPackages = [ config.services.hylafax.package ];
     users.users.uucp = {
       uid = config.ids.uids.uucp;
       group = "uucp";
diff --git a/nixos/modules/services/networking/hylafax/options.nix b/nixos/modules/services/networking/hylafax/options.nix
index 876e9aae65c5..213ad696d512 100644
--- a/nixos/modules/services/networking/hylafax/options.nix
+++ b/nixos/modules/services/networking/hylafax/options.nix
@@ -15,6 +15,7 @@ let
     mkIf
     mkMerge
     mkOption
+    mkPackageOption
     ;
   inherit (lib.types)
     attrsOf
@@ -143,6 +144,8 @@ in
 
     enable = mkEnableOption "HylaFAX server";
 
+    package = mkPackageOption pkgs "HylaFAX" { default = "hylafaxplus"; };
+
     autostart = mkOption {
       type = bool;
       default = true;
diff --git a/nixos/modules/services/networking/hylafax/spool.sh b/nixos/modules/services/networking/hylafax/spool.sh
index 8b723df77df9..9a5f5052cf64 100755
--- a/nixos/modules/services/networking/hylafax/spool.sh
+++ b/nixos/modules/services/networking/hylafax/spool.sh
@@ -80,7 +80,7 @@ touch clientlog faxcron.lastrun xferfaxlog
 chown @faxuser@:@faxgroup@ clientlog faxcron.lastrun xferfaxlog
 
 # create symlinks for frozen directories/files
-lnsym --target-directory=. "@hylafaxplus@"/spool/{COPYRIGHT,bin,config}
+lnsym --target-directory=. "@package@"/spool/{COPYRIGHT,bin,config}
 
 # create empty temporary directories
 update --mode=0700 -d client dev status
@@ -93,7 +93,7 @@ install -d "@spoolAreaPath@/etc"
 cd "@spoolAreaPath@/etc"
 
 # create symlinks to all files in template's etc
-lnsym --target-directory=. "@hylafaxplus@/spool/etc"/*
+lnsym --target-directory=. "@package@/spool/etc"/*
 
 # set LOCKDIR in setup.cache
 sed --regexp-extended 's|^(UUCP_LOCKDIR=).*$|\1'"'@lockPath@'|g" --in-place setup.cache
diff --git a/nixos/modules/services/networking/hylafax/systemd.nix b/nixos/modules/services/networking/hylafax/systemd.nix
index 1f647d668b2d..d0cc0f230278 100644
--- a/nixos/modules/services/networking/hylafax/systemd.nix
+++ b/nixos/modules/services/networking/hylafax/systemd.nix
@@ -22,7 +22,7 @@ let
   mkSpoolCmd =
     prefix: program: posArg: options:
     let
-      start = "${prefix}${pkgs.hylafaxplus}/spool/bin/${program}";
+      start = "${prefix}${cfg.package}/spool/bin/${program}";
       optionsList = toGNUCommandLine { mkOptionName = k: "-${k}"; } (
         { q = cfg.spoolAreaPath; } // options
       );
@@ -54,7 +54,7 @@ let
         { name, type, ... }@modem:
         ''
           # check if modem config file exists:
-          test -f "${pkgs.hylafaxplus}/spool/config/${type}"
+          test -f "${cfg.package}/spool/config/${type}"
           ln \
             --symbolic \
             --no-target-directory \
@@ -75,8 +75,8 @@ let
       faxgroup = "uucp";
       lockPath = "/var/lock";
       inherit globalConfigPath modemConfigPath;
-      inherit (cfg) spoolAreaPath userAccessFile;
-      inherit (pkgs) hylafaxplus runtimeShell;
+      inherit (cfg) package spoolAreaPath userAccessFile;
+      inherit (pkgs) runtimeShell;
     };
   };
 
