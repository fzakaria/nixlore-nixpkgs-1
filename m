From: "zopsicle" <50083900+zopsicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qemu-vm.nix: Fix consoles option example
Date: Tue, 07 May 2024 20:43:20 +0000
Message-ID: <309939.patch.9d3c0998e4cd@nixpkgs.nixlore.dev>
In-Reply-To: <309939@nixpkgs.nixlore.dev>
References: <309939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309939/commits/9d3c0998e4cdd540b96d13ebf57852e3c9d58213
X-GitHub-Login: zopsicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The previous example included the `console=` prefix, but this prefix is
automatically added where the option is consumed.
---
 nixos/modules/virtualisation/qemu-vm.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
index 6f275baf60dc..c4ee6e408763 100644
--- a/nixos/modules/virtualisation/qemu-vm.nix
+++ b/nixos/modules/virtualisation/qemu-vm.nix
@@ -709,7 +709,7 @@ in
         default = let
           consoles = [ "${qemu-common.qemuSerialDevice},115200n8" "tty0" ];
         in if cfg.graphics then consoles else reverseList consoles;
-        example = [ "console=tty1" ];
+        example = [ "tty1" ];
         description = lib.mdDoc ''
           The output console devices to pass to the kernel command line via the
           `console` parameter, the primary console is the last
