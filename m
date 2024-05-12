From: "mood" <74420740+no-mood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] Added ssh support by exporting SSH_AUTH_SOCK
Date: Sun, 12 May 2024 01:45:33 +0000
Message-ID: <310978.patch.47f2e3d7df61@nixpkgs.nixlore.dev>
In-Reply-To: <310978@nixpkgs.nixlore.dev>
References: <310978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310978/commits/47f2e3d7df61993cebc0ead702de05f08afdb5be
X-GitHub-Login: no-mood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/desktops/gnome/gnome-keyring.nix | 21 +++++++++++++++++--
 1 file changed, 19 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/desktops/gnome/gnome-keyring.nix b/nixos/modules/services/desktops/gnome/gnome-keyring.nix
index 79bce0ade2fc..4f2befebc90c 100644
--- a/nixos/modules/services/desktops/gnome/gnome-keyring.nix
+++ b/nixos/modules/services/desktops/gnome/gnome-keyring.nix
@@ -1,7 +1,9 @@
 # GNOME Keyring daemon.
 
 { config, pkgs, lib, ... }:
-
+let
+  cfg = config.services.gnome.gnome-keyring;
+in
 {
 
   meta = {
@@ -24,6 +26,15 @@
         '';
       };
 
+      enableSSHSupport = lib.mkOption {
+        type = lib.types.bool;
+        default = false;
+        description = ''
+          Enable SSH agent support in Gnome Keyring by setting SSH_AUTH_SOCK
+          environment variable correctly.
+        '';
+      };
+
     };
 
   };
@@ -31,7 +42,7 @@
 
   ###### implementation
 
-  config = lib.mkIf config.services.gnome.gnome-keyring.enable {
+  config = lib.mkIf cfg.enable {
 
     environment.systemPackages = [ pkgs.gnome.gnome-keyring ];
 
@@ -48,6 +59,12 @@
       source = "${pkgs.gnome.gnome-keyring}/bin/gnome-keyring-daemon";
     };
 
+    environment.extraInit = lib.mkIf cfg.enableSSHSupport ''
+      if [ -z "$SSH_AUTH_SOCK" -a -n "$XDG_RUNTIME_DIR" ]; then
+        export SSH_AUTH_SOCK="$XDG_RUNTIME_DIR/keyring/ssh"
+      fi
+    '';
+
   };
 
 }
