From: "pinn3" <iam@lacking.education>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dwm: format module with nixfmt
Date: Tue, 14 Nov 2023 15:28:03 +0000
Message-ID: <267471.patch.385a87c5f8f0@nixpkgs.nixlore.dev>
In-Reply-To: <267471@nixpkgs.nixlore.dev>
References: <267471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267471/commits/385a87c5f8f0a99b318f4fe469fe7f8032776181
X-GitHub-Login: pinn3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/x11/window-managers/dwm.nix      | 28 ++++++++-----------
 1 file changed, 12 insertions(+), 16 deletions(-)

diff --git a/nixos/modules/services/x11/window-managers/dwm.nix b/nixos/modules/services/x11/window-managers/dwm.nix
index fde75c7c99c4..10ec7563d4af 100644
--- a/nixos/modules/services/x11/window-managers/dwm.nix
+++ b/nixos/modules/services/x11/window-managers/dwm.nix
@@ -6,9 +6,7 @@ let
 
   cfg = config.services.xserver.windowManager.dwm;
 
-in
-
-{
+in {
 
   ###### interface
 
@@ -16,8 +14,8 @@ in
     services.xserver.windowManager.dwm = {
       enable = mkEnableOption "dwm";
       extraSessionCommands = mkOption {
-        default     = "";
-        type        = types.lines;
+        default = "";
+        type = types.lines;
         description = ''
           Shell commands executed just before dwm is started.
         '';
@@ -37,22 +35,20 @@ in
     };
   };
 
-
   ###### implementation
 
   config = mkIf cfg.enable {
 
-    services.xserver.windowManager.session = singleton
-      { name = "dwm";
-        start =
-          ''
-            ${cfg.extraSessionCommands}
+    services.xserver.windowManager.session = singleton {
+      name = "dwm";
+      start = ''
+        ${cfg.extraSessionCommands}
 
-            export _JAVA_AWT_WM_NONREPARENTING=1
-            dwm &
-            waitPID=$!
-          '';
-      };
+        export _JAVA_AWT_WM_NONREPARENTING=1
+        dwm &
+        waitPID=$!
+      '';
+    };
 
     environment.systemPackages = [ cfg.package ];
 
