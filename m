From: "Julien Malka" <julien@malka.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/tests/systemd-boot: remove secure-boot test
Date: Sat, 02 Mar 2024 22:34:59 +0000
Message-ID: <292900.patch.f364f798ddad@nixpkgs.nixlore.dev>
In-Reply-To: <292900@nixpkgs.nixlore.dev>
References: <292900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292900/commits/f364f798ddadd3d0fb2595b45680287b6a15c270
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test was originally added in 9188bb51 but did not get maintainer's approval and is maintainer-less.
---
 nixos/tests/systemd-boot.nix | 28 ----------------------------
 1 file changed, 28 deletions(-)

diff --git a/nixos/tests/systemd-boot.nix b/nixos/tests/systemd-boot.nix
index 54c380602bd4..ecaeff52b432 100644
--- a/nixos/tests/systemd-boot.nix
+++ b/nixos/tests/systemd-boot.nix
@@ -106,34 +106,6 @@ in
     '';
   };
 
-  # Test that systemd-boot works with secure boot
-  secureBoot = makeTest {
-    name = "systemd-boot-secure-boot";
-
-    nodes.machine = {
-      imports = [ common ];
-      environment.systemPackages = [ pkgs.sbctl ];
-      virtualisation.useSecureBoot = true;
-    };
-
-    testScript = let
-      efiArch = pkgs.stdenv.hostPlatform.efiArch;
-    in { nodes, ... }: ''
-      machine.start(allow_reboot=True)
-      machine.wait_for_unit("multi-user.target")
-
-      machine.succeed("sbctl create-keys")
-      machine.succeed("sbctl enroll-keys --yes-this-might-brick-my-machine")
-      machine.succeed('sbctl sign /boot/EFI/systemd/systemd-boot${efiArch}.efi')
-      machine.succeed('sbctl sign /boot/EFI/BOOT/BOOT${toUpper efiArch}.EFI')
-      machine.succeed('sbctl sign /boot/EFI/nixos/*${nodes.machine.system.boot.loader.kernelFile}.efi')
-
-      machine.reboot()
-
-      assert "Secure Boot: enabled (user)" in machine.succeed("bootctl status")
-    '';
-  };
-
   basicXbootldr = makeTest {
     name = "systemd-boot-xbootldr";
     meta.maintainers = with pkgs.lib.maintainers; [ sdht0 ];
