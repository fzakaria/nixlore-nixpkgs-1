From: "mrtnvgr" <root@unixis.fun>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/iso-image: expose boot entries
Date: Thu, 29 Feb 2024 16:36:08 +0000
Message-ID: <292357.patch.d27ad5cd68d8@nixpkgs.nixlore.dev>
In-Reply-To: <292357@nixpkgs.nixlore.dev>
References: <292357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292357/commits/d27ad5cd68d8aea0a1e94817e3532bf51bf058b1
X-GitHub-Login: mrtnvgr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will allow users to specify and override boot entries.
E.g. creating a boot variant with `toram` flag to increase performance.
---
 nixos/modules/installer/cd-dvd/iso-image.nix | 24 ++++++++++++--------
 1 file changed, 15 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/installer/cd-dvd/iso-image.nix b/nixos/modules/installer/cd-dvd/iso-image.nix
index 6adb94e09aff..75fa6d725290 100644
--- a/nixos/modules/installer/cd-dvd/iso-image.nix
+++ b/nixos/modules/installer/cd-dvd/iso-image.nix
@@ -62,15 +62,7 @@ let
     };
 
   in
-    menuBuilderGrub2
-    finalCfg
-    [
-      { class = "installer"; }
-      { class = "nomodeset"; params = "nomodeset"; }
-      { class = "copytoram"; params = "copytoram"; }
-      { class = "debug";     params = "debug"; }
-    ]
-  ;
+    menuBuilderGrub2 finalCfg config.isoImage.bootEntries;
 
   # Timeout in syslinux is in units of 1/10 of a second.
   # null means max timeout (35996, just under 1h in 1/10 seconds)
@@ -706,6 +698,20 @@ in
       '';
     };
 
+    isoImage.bootEntries = mkOption {
+      default = [
+        { class = "installer"; }
+        { class = "nomodeset"; params = "nomodeset"; }
+        { class = "copytoram"; params = "copytoram"; }
+        { class = "debug";     params = "debug"; }
+      ];
+      example = [ { class = "toram"; params = "toram"; } ];
+      type = with types; listOf (attrsOf (uniq str));
+      description = lib.mdDoc ''
+        List of boot entries with params.
+      '';
+    };
+
   };
 
   # store them in lib so we can mkImageMediaOverride the
