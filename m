From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/sudo-rs: align sudo and sudo-rs config
Date: Sun, 02 Mar 2025 16:43:48 +0000
Message-ID: <386423.patch.4e17c9546fa3@nixpkgs.nixlore.dev>
In-Reply-To: <386423@nixpkgs.nixlore.dev>
References: <386423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386423/commits/4e17c9546fa35d79ad362268e99577383f611bc6
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since the latest release, sudo-rs supports all what we need
---
 nixos/modules/config/terminfo.nix  | 18 ++++++++++++------
 nixos/modules/security/sudo-rs.nix |  2 +-
 2 files changed, 13 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/config/terminfo.nix b/nixos/modules/config/terminfo.nix
index c81d9fe0d8e3..f38bc20db076 100644
--- a/nixos/modules/config/terminfo.nix
+++ b/nixos/modules/config/terminfo.nix
@@ -76,12 +76,18 @@
       export TERM=$TERM
     '';
 
-    security.sudo.extraConfig = lib.mkIf config.security.sudo.keepTerminfo ''
-
-      # Keep terminfo database for root and %wheel.
-      Defaults:root,%wheel env_keep+=TERMINFO_DIRS
-      Defaults:root,%wheel env_keep+=TERMINFO
-    '';
+    security =
+      let
+        extraConfig = ''
 
+          # Keep terminfo database for root and %wheel.
+          Defaults:root,%wheel env_keep+=TERMINFO_DIRS
+          Defaults:root,%wheel env_keep+=TERMINFO
+        '';
+      in
+      lib.mkIf config.security.sudo.keepTerminfo {
+        sudo = { inherit extraConfig; };
+        sudo-rs = { inherit extraConfig; };
+      };
   };
 }
diff --git a/nixos/modules/security/sudo-rs.nix b/nixos/modules/security/sudo-rs.nix
index 342669b4300b..14c8929f281a 100644
--- a/nixos/modules/security/sudo-rs.nix
+++ b/nixos/modules/security/sudo-rs.nix
@@ -36,7 +36,7 @@ in
 
     defaultOptions = lib.mkOption {
       type = with lib.types; listOf str;
-      default = [ ];
+      default = [ "SETENV" ];
       description = ''
         Options used for the default rules, granting `root` and the
         `wheel` group permission to run any command as any user.
