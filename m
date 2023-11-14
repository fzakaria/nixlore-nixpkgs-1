From: "pinn3" <iam@lacking.education>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dwm: add extraSessionCommands option
Date: Tue, 14 Nov 2023 15:28:02 +0000
Message-ID: <267471.patch.d40983ba3448@nixpkgs.nixlore.dev>
In-Reply-To: <267471@nixpkgs.nixlore.dev>
References: <267471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267471/commits/d40983ba34488f05bbb4194f574bc84c39925cf1
X-GitHub-Login: pinn3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/x11/window-managers/dwm.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/nixos/modules/services/x11/window-managers/dwm.nix b/nixos/modules/services/x11/window-managers/dwm.nix
index c81a834a0679..fde75c7c99c4 100644
--- a/nixos/modules/services/x11/window-managers/dwm.nix
+++ b/nixos/modules/services/x11/window-managers/dwm.nix
@@ -15,6 +15,13 @@ in
   options = {
     services.xserver.windowManager.dwm = {
       enable = mkEnableOption "dwm";
+      extraSessionCommands = mkOption {
+        default     = "";
+        type        = types.lines;
+        description = ''
+          Shell commands executed just before dwm is started.
+        '';
+      };
       package = mkPackageOption pkgs "dwm" {
         example = ''
           pkgs.dwm.overrideAttrs (oldAttrs: rec {
@@ -39,6 +46,8 @@ in
       { name = "dwm";
         start =
           ''
+            ${cfg.extraSessionCommands}
+
             export _JAVA_AWT_WM_NONREPARENTING=1
             dwm &
             waitPID=$!
