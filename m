From: "Chris Pick" <chris@chrispick.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/macos-builder add allowRoot option
Date: Tue, 19 Mar 2024 17:28:18 +0000
Message-ID: <297229.patch.05c6e399a7e7@nixpkgs.nixlore.dev>
In-Reply-To: <297229@nixpkgs.nixlore.dev>
References: <297229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297229/commits/05c6e399a7e7787bfb95ee6a1994911d4f40edb8
X-GitHub-Login: cpick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allow the builder's "builder" user to become root via `sudo`.
---
 nixos/modules/profiles/macos-builder.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/nixos/modules/profiles/macos-builder.nix b/nixos/modules/profiles/macos-builder.nix
index 3d688a3c84ce..5c6b6d2861a3 100644
--- a/nixos/modules/profiles/macos-builder.nix
+++ b/nixos/modules/profiles/macos-builder.nix
@@ -89,6 +89,14 @@ in
         The localhost host port to forward TCP to the guest port.
       '';
     };
+    allowRoot = mkOption {
+      default = false;
+      type = types.bool;
+      example = true;
+      description = ''
+        Allow the user to become root.
+      '';
+    };
   };
 
   config = {
@@ -217,8 +225,11 @@ in
 
     users.users."${user}" = {
       isNormalUser = true;
+      extraGroups = lib.mkIf cfg.allowRoot [ "wheel" ];
     };
 
+    security.sudo.wheelNeedsPassword = !cfg.allowRoot;
+
     security.polkit.enable = true;
 
     security.polkit.extraConfig = ''
