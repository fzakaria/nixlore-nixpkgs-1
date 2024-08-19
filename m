From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixosTests.systemd-boot.memtest86: only run on `x86_64-linux`
Date: Mon, 19 Aug 2024 14:11:17 +0000
Message-ID: <335825.patch.c749611b69ca@nixpkgs.nixlore.dev>
In-Reply-To: <335825@nixpkgs.nixlore.dev>
References: <335825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335825/commits/c749611b69caa94552110c8e8ff2c8d4f55ba40d
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The seemed to block the `nixos-unstable` channel
due to an evaluation error for `aarch64-linux`.
---
 nixos/tests/systemd-boot.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/systemd-boot.nix b/nixos/tests/systemd-boot.nix
index c94050cf816a..a60fa06ee2b1 100644
--- a/nixos/tests/systemd-boot.nix
+++ b/nixos/tests/systemd-boot.nix
@@ -269,7 +269,7 @@ in
     '';
   };
 
-  memtest86 = makeTest {
+  memtest86 = pkgs.lib.mkIf (system == "x86_64-linux") (makeTest {
     name = "systemd-boot-memtest86";
     meta.maintainers = with pkgs.lib.maintainers; [ julienmalka ];
 
@@ -282,7 +282,7 @@ in
       machine.succeed("test -e /boot/loader/entries/memtest86.conf")
       machine.succeed("test -e /boot/efi/memtest86/memtest.efi")
     '';
-  };
+  });
 
   netbootxyz = makeTest {
     name = "systemd-boot-netbootxyz";
