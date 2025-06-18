From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/installer: fixup check for description strings
Date: Wed, 18 Jun 2025 10:41:12 +0000
Message-ID: <417800.patch.cfee72093615@nixpkgs.nixlore.dev>
In-Reply-To: <417800@nixpkgs.nixlore.dev>
References: <417800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417800/commits/cfee7209361535feb12d702bd7c2a39137e1fe9c
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The explanations for humans changed a bit, breaking this test :-/
---
 nixos/tests/installer.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/installer.nix b/nixos/tests/installer.nix
index 6c7b97d055bc..56f1b4f19bfb 100644
--- a/nixos/tests/installer.nix
+++ b/nixos/tests/installer.nix
@@ -296,7 +296,7 @@ let
       with subtest("Test nixos-option"):
           kernel_modules = target.succeed("nixos-option boot.initrd.kernelModules")
           assert "virtio_console" in kernel_modules
-          assert "List of modules" in kernel_modules
+          assert "list of modules" in kernel_modules
           assert "qemu-guest.nix" in kernel_modules
 
       target.shutdown()
