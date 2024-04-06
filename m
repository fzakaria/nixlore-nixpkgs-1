From: =?utf-8?q?Jozef_Holl=C3=BD?= <1708197+j2ghz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] PR feedback: Replace pkg variable, move package statement
Date: Sat, 06 Apr 2024 22:33:55 +0000
Message-ID: <302204.patch.a96dce89d048@nixpkgs.nixlore.dev>
In-Reply-To: <302204@nixpkgs.nixlore.dev>
References: <302204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302204/commits/a96dce89d04813c5cce8eb967cc2dd3640aa016c
X-GitHub-Login: j2ghz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/nzbget.nix | 15 +++++++--------
 1 file changed, 7 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/services/misc/nzbget.nix b/nixos/modules/services/misc/nzbget.nix
index 6b1dc8a159d8..c3e354550e9b 100644
--- a/nixos/modules/services/misc/nzbget.nix
+++ b/nixos/modules/services/misc/nzbget.nix
@@ -4,7 +4,6 @@ with lib;
 
 let
   cfg = config.services.nzbget;
-  pkg = cfg.package;
   stateDir = "/var/lib/nzbget";
   configFile = "${stateDir}/nzbget.conf";
   configOpts = concatStringsSep " " (mapAttrsToList (name: value: "-o ${name}=${escapeShellArg (toStr value)}") cfg.settings);
@@ -27,6 +26,8 @@ in
     services.nzbget = {
       enable = mkEnableOption (lib.mdDoc "NZBGet");
 
+      package = mkPackageOption pkgs "nzbget" { };
+
       user = mkOption {
         type = types.str;
         default = "nzbget";
@@ -51,8 +52,6 @@ in
           MainDir = "/data";
         };
       };
-
-      package = mkPackageOption pkgs "nzbget" { };
     };
   };
 
@@ -69,8 +68,8 @@ in
       InfoTarget = "screen";
       DetailTarget = "screen";
       # required paths
-      ConfigTemplate = "${pkg}/share/nzbget/nzbget.conf";
-      WebDir = "${pkg}/share/nzbget/webui";
+      ConfigTemplate = "${cfg.package}/share/nzbget/nzbget.conf";
+      WebDir = "${cfg.package}/share/nzbget/webui";
       # nixos handles package updates
       UpdateCheck = "none";
     };
@@ -86,7 +85,7 @@ in
 
       preStart = ''
         if [ ! -f ${configFile} ]; then
-          ${pkgs.coreutils}/bin/install -m 0700 ${pkg}/share/nzbget/nzbget.conf ${configFile}
+          ${pkgs.coreutils}/bin/install -m 0700 ${cfg.package}/share/nzbget/nzbget.conf ${configFile}
         fi
       '';
 
@@ -97,8 +96,8 @@ in
         Group = cfg.group;
         UMask = "0002";
         Restart = "on-failure";
-        ExecStart = "${pkg}/bin/nzbget --server --configfile ${stateDir}/nzbget.conf ${configOpts}";
-        ExecStop = "${pkg}/bin/nzbget --quit";
+        ExecStart = "${cfg.package}/bin/nzbget --server --configfile ${stateDir}/nzbget.conf ${configOpts}";
+        ExecStop = "${cfg.package}/bin/nzbget --quit";
       };
     };
 
