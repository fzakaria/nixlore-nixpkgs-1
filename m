From: "gustavderdrache" <gustavderdrache@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos-generate-config: Add test for Flake=1 option
Date: Fri, 23 May 2025 22:36:57 +0000
Message-ID: <410332.patch.d5960b9e0318@nixpkgs.nixlore.dev>
In-Reply-To: <410332@nixpkgs.nixlore.dev>
References: <410332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410332/commits/d5960b9e0318c33ca2a4c44e7d2ff74587608011
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/nixos-generate-config.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/nixos/tests/nixos-generate-config.nix b/nixos/tests/nixos-generate-config.nix
index c887403bbda3..175849bcac62 100644
--- a/nixos/tests/nixos-generate-config.nix
+++ b/nixos/tests/nixos-generate-config.nix
@@ -46,5 +46,11 @@
     machine.succeed("rm -rf /etc/nixos")
     machine.succeed("nixos-generate-config --flake")
     machine.succeed("nix-instantiate --parse /etc/nixos/flake.nix /etc/nixos/configuration.nix /etc/nixos/hardware-configuration.nix")
+
+    machine.succeed("mv /etc/nixos /etc/nixos-with-flake-arg")
+    machine.succeed("printf '[Defaults]\nFlake = 1\n' > /etc/nixos-generate-config.conf")
+    machine.succeed("nixos-generate-config")
+    machine.succeed("nix-instantiate --parse /etc/nixos/flake.nix /etc/nixos/configuration.nix /etc/nixos/hardware-configuration.nix")
+    machine.succeed("diff -r /etc/nixos /etc/nixos-with-flake-arg")
   '';
 }
