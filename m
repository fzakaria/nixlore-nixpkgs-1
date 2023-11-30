From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/libvirtd: add netcat and support
Date: Thu, 30 Nov 2023 20:04:35 +0000
Message-ID: <271270.patch.4b2c4e5c1cac@nixpkgs.nixlore.dev>
In-Reply-To: <271270@nixpkgs.nixlore.dev>
References: <271270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271270/commits/4b2c4e5c1cac07b54f1fdd49378d3d01f3fe34fe
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

see: https://github.com/NixOS/nixpkgs/issues/180806
(cherry picked from commit 1b5617e25bc7b4f2390898e895792be5f0e68c6e)
---
 nixos/modules/virtualisation/libvirtd.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/libvirtd.nix b/nixos/modules/virtualisation/libvirtd.nix
index 708c577ec1ed..39aabcd7f417 100644
--- a/nixos/modules/virtualisation/libvirtd.nix
+++ b/nixos/modules/virtualisation/libvirtd.nix
@@ -434,7 +434,7 @@ in
         ] ++ cfg.extraOptions
       );
 
-      path = [ cfg.qemu.package ] # libvirtd requires qemu-img to manage disk images
+      path = [ cfg.qemu.package pkgs.netcat ] # libvirtd requires qemu-img to manage disk images
         ++ optional vswitch.enable vswitch.package
         ++ optional cfg.qemu.swtpm.enable cfg.qemu.swtpm.package;
 
