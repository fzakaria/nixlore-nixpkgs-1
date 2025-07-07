From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.kexec: fix test
Date: Mon, 07 Jul 2025 04:11:11 +0000
Message-ID: <423097.patch.7e04a534ad19@nixpkgs.nixlore.dev>
In-Reply-To: <423097@nixpkgs.nixlore.dev>
References: <423097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423097/commits/7e04a534ad19b31448c98550bcd3d9c51eb1cd06
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The kexec test has been broken since
878922a902c79fccf7bb606e18a1dc54eb1dcb61, which breaks the read-only
package-set enforcement that tests have.
---
 nixos/tests/kexec.nix | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/nixos/tests/kexec.nix b/nixos/tests/kexec.nix
index e06d39a8d826..0e40796a86c0 100644
--- a/nixos/tests/kexec.nix
+++ b/nixos/tests/kexec.nix
@@ -21,11 +21,7 @@
       {
         virtualisation.vlans = [ ];
         environment.systemPackages = [ pkgs.hello ];
-        imports = [
-          "${modulesPath}/installer/netboot/netboot-minimal.nix"
-          "${modulesPath}/testing/test-instrumentation.nix"
-          "${modulesPath}/profiles/qemu-guest.nix"
-        ];
+        imports = [ "${modulesPath}/installer/netboot/netboot.nix" ];
       };
   };
 
