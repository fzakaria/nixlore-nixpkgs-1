From: "Kira Bruneau" <kira.bruneau@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/14] nixosTests.sway: use hardware acceleration in interactive mode
Date: Fri, 05 Jan 2024 20:54:45 +0000
Message-ID: <279009.patch.b7d611150ff7@nixpkgs.nixlore.dev>
In-Reply-To: <279009@nixpkgs.nixlore.dev>
References: <279009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279009/commits/b7d611150ff795b325e71cafd1efab0323487cf6
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/sway.nix | 14 +++++---------
 1 file changed, 5 insertions(+), 9 deletions(-)

diff --git a/nixos/tests/sway.nix b/nixos/tests/sway.nix
index 28503e370318..32347a61d088 100644
--- a/nixos/tests/sway.nix
+++ b/nixos/tests/sway.nix
@@ -19,15 +19,7 @@ import ./make-test-python.nix ({ pkgs, lib, ... }: {
       # For glinfo and wayland-info:
       systemPackages = with pkgs; [ mesa-demos wayland-utils alacritty ];
       # Use a fixed SWAYSOCK path (for swaymsg):
-      variables = {
-        "SWAYSOCK" = "/tmp/sway-ipc.sock";
-        # TODO: Investigate if we can get hardware acceleration to work (via
-        # virtio-gpu and Virgil). We currently have to use the Pixman software
-        # renderer since the GLES2 renderer doesn't work inside the VM (even
-        # with WLR_RENDERER_ALLOW_SOFTWARE):
-        # "WLR_RENDERER_ALLOW_SOFTWARE" = "1";
-        "WLR_RENDERER" = "pixman";
-      };
+      variables."SWAYSOCK" = "/tmp/sway-ipc.sock";
       # For convenience:
       shellAliases = {
         test-x11 = "glinfo | tee /tmp/test-x11.out && touch /tmp/test-x11-exit-ok";
@@ -72,6 +64,10 @@ import ./make-test-python.nix ({ pkgs, lib, ... }: {
     programs.gnupg.agent.enable = true;
   };
 
+  interactive.nodes.machine = {
+    virtualisation.opengl = true;
+  };
+
   testScript = { nodes, ... }: ''
     import shlex
     import json
