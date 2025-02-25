From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sudo-rs: 0.2.3 -> 0.2.4
Date: Tue, 25 Feb 2025 16:53:13 +0000
Message-ID: <385039.c2682649680@nixpkgs.nixlore.dev>
In-Reply-To: <385039@nixpkgs.nixlore.dev>
References: <385039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385039#issuecomment-2682649680
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that with this version, we can remove the last main differences between sudo and sudo-rs:

```patch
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
```
