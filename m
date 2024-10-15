From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixosTests.amazon-init-shell: test switching during amazon-init
Date: Tue, 15 Oct 2024 03:29:02 +0000
Message-ID: <348668.patch.7c828e9e1a2e@nixpkgs.nixlore.dev>
In-Reply-To: <348668@nixpkgs.nixlore.dev>
References: <348668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348668/commits/7c828e9e1a2e6cc35813223839f582e9c7f2fe92
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In order to emulate the `nixos-rebuild switch` that is called if the EC2
user data is a nix expression, run the switch-to-configuration script
for the current running config.
---
 nixos/tests/amazon-init-shell.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/amazon-init-shell.nix b/nixos/tests/amazon-init-shell.nix
index 3c040841b6d2..da4480ed5778 100644
--- a/nixos/tests/amazon-init-shell.nix
+++ b/nixos/tests/amazon-init-shell.nix
@@ -18,16 +18,21 @@ makeTest {
   meta = with maintainers; {
     maintainers = [ urbas ];
   };
-  nodes.machine = { ... }:
+  nodes.machine = { lib, pkgs, ... }:
   {
     imports = [ ../modules/profiles/headless.nix ../modules/virtualisation/amazon-init.nix ];
     services.openssh.enable = true;
+    system.switch.enable = true;
     networking.hostName = "";
     environment.etc."ec2-metadata/user-data" = {
       text = ''
         #!/usr/bin/bash
 
         echo successful > /tmp/evidence
+
+        # Emulate running nixos-rebuild switch, just without any building.
+        # https://github.com/nixos/nixpkgs/blob/4c62505847d88f16df11eff3c81bf9a453a4979e/nixos/modules/virtualisation/amazon-init.nix#L55
+        /run/current-system/bin/switch-to-configuration test
       '';
     };
   };
