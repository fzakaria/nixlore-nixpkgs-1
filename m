From: "Alice Jacka" <jacka.alice@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] nixos/loader: add timestampFormat option
Date: Fri, 20 Dec 2024 23:37:14 +0000
Message-ID: <366958.patch.883649bbb70e@nixpkgs.nixlore.dev>
In-Reply-To: <366958@nixpkgs.nixlore.dev>
References: <366958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366958/commits/883649bbb70ee3380d28aaf6f205ab80b7d77a00
X-GitHub-Login: non-bin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unify bootloader generation timestamp format, and allow for customisation
---
 nixos/modules/system/boot/loader/loader.nix | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/system/boot/loader/loader.nix b/nixos/modules/system/boot/loader/loader.nix
index bc876ff8f804..a8f83da06245 100644
--- a/nixos/modules/system/boot/loader/loader.nix
+++ b/nixos/modules/system/boot/loader/loader.nix
@@ -8,13 +8,22 @@ with lib;
     (mkRenamedOptionModule [ "boot" "loader" "gummiboot" "timeout" ] [ "boot" "loader" "timeout" ])
   ];
 
-  options = {
-    boot.loader.timeout = mkOption {
+  options.boot.loader = {
+    timeout = mkOption {
       default = 5;
       type = types.nullOr types.int;
       description = ''
         Timeout (in seconds) until loader boots the default menu item. Use null if the loader menu should be displayed indefinitely.
       '';
     };
+
+    timestampFormat = mkOption {
+      default = "%F";
+      example = "%F %H:%M";
+      type = types.str;
+      description = ''
+        How to display timestamps in the boot menu, in strftime format. See [the strftime manpage](https://www.man7.org/linux/man-pages/man3/strftime.3.html)
+      '';
+    };
   };
 }
