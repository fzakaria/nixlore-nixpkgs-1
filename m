From: "Guillaume Fournier" <35076723+giomf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/crashdump: Set defaults for x86_64-linux
Date: Mon, 27 Jan 2025 18:22:34 +0000
Message-ID: <377370.patch.03eb498db589@nixpkgs.nixlore.dev>
In-Reply-To: <377370@nixpkgs.nixlore.dev>
References: <377370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377370/commits/03eb498db58903582721818cfb2a7221b2ba13f8
X-GitHub-Login: giomf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Alexander Gerasiov <gerasiov@avride.ai>
---
 nixos/modules/misc/crashdump.nix | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/misc/crashdump.nix b/nixos/modules/misc/crashdump.nix
index cb4a600a71e5..9964357798d1 100644
--- a/nixos/modules/misc/crashdump.nix
+++ b/nixos/modules/misc/crashdump.nix
@@ -47,10 +47,7 @@ in
         };
         architectureOptions = lib.mkOption {
           type = lib.types.listOf lib.types.str;
-          default = [
-            "--reset-vga"
-            "--console-vga"
-          ];
+          default = [ ];
           description = ''
             Architecture options that will be passed to kexec.
           '';
@@ -62,6 +59,15 @@ in
   ###### implementation
 
   config = lib.mkIf crashdump.enable {
+    boot.crashDump.architectureOptions = lib.mkDefault (
+      if pkgs.stdenv.isx86_64 && pkgs.stdenv.isLinux then
+        [
+          "--reset-vga"
+          "--console-vga"
+        ]
+      else
+        [ ]
+    );
     boot = {
       postBootCommands = ''
         echo "loading crashdump kernel...";
