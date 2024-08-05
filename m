From: "J" <j@openmesh.network>
To: nixpkgs@nixlore.dev
Subject: [PATCH 060/100] Initial netboot configuration for dynamic agent module import
Date: Mon, 05 Aug 2024 04:07:09 +0000
Message-ID: <332392.patch.7c09d93cc89f@nixpkgs.nixlore.dev>
In-Reply-To: <332392@nixpkgs.nixlore.dev>
References: <332392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332392/commits/7c09d93cc89f15f7544b67a93ae6ffdbb1b1eaee
X-GitHub-Login: harrys522
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 systems/netboot.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/systems/netboot.nix b/systems/netboot.nix
index d5204f16656b..ef1407484afc 100644
--- a/systems/netboot.nix
+++ b/systems/netboot.nix
@@ -33,6 +33,9 @@ let
       netboot = {
         squashfsCompression = "gzip -Xcompression-level 1";
       };
+      boot = {
+        postBootCommands = ''nixos-generate-config && echo '{config,lib,pkgs,...}:{imports=[./hardware-configuration.nix] ++ lib.optional (builtins.pathExists ./local-configuration.nix) ./local-configuration.nix; boot.loader.grub.enable=false;}' > /etc/nixos/configuration.nix'';
+      };
       networking = {
         hostName = "xnode";
       };
