From: "Kira Bruneau" <kira.bruneau@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/14] nixos/qemu-vm: use software rendering when opengl is needed but disabled
Date: Fri, 05 Jan 2024 20:54:44 +0000
Message-ID: <279009.patch.9c5467c2c453@nixpkgs.nixlore.dev>
In-Reply-To: <279009@nixpkgs.nixlore.dev>
References: <279009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279009/commits/9c5467c2c4535dec3d9c59da7e4faf3292fab695
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/qemu-vm.nix | 2 ++
 nixos/tests/cage.nix                     | 3 ---
 nixos/tests/cagebreak.nix                | 3 ---
 nixos/tests/mate-wayland.nix             | 3 ---
 nixos/tests/phosh.nix                    | 1 -
 nixos/tests/seatd.nix                    | 1 -
 nixos/tests/sway.nix                     | 3 ---
 nixos/tests/tinywl.nix                   | 3 ---
 8 files changed, 2 insertions(+), 17 deletions(-)

diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
index 95a8d0ce7661..7aaf2adadff8 100644
--- a/nixos/modules/virtualisation/qemu-vm.nix
+++ b/nixos/modules/virtualisation/qemu-vm.nix
@@ -1166,6 +1166,8 @@ in
       (mkIf pkgs.stdenv.hostPlatform.isx86 (mkMerge [
         [ "-usb" "-device usb-tablet,bus=usb-bus.0" ]
         (mkIf cfg.opengl [ "-vga none" "-device virtio-gpu-gl-pci" ])
+        # Use software rendering when opengl is required, but hardware acceleration is disabled
+        (mkIf (!cfg.opengl && config.hardware.opengl.enable) [ "-vga none" "-device virtio-gpu-pci" ])
       ]))
       (mkIf pkgs.stdenv.hostPlatform.isAarch (mkMerge [
         [ "-device usb-ehci,id=usb0" "-device usb-kbd" "-device usb-tablet" ]
diff --git a/nixos/tests/cage.nix b/nixos/tests/cage.nix
index 3b49185124f3..134bd8b2429f 100644
--- a/nixos/tests/cage.nix
+++ b/nixos/tests/cage.nix
@@ -18,9 +18,6 @@ import ./make-test-python.nix ({ pkgs, ...} :
       user = "alice";
       program = "${pkgs.xterm}/bin/xterm";
     };
-
-    # Need to switch to a different GPU driver than the default one (-vga std) so that Cage can launch:
-    virtualisation.qemu.options = [ "-vga none -device virtio-gpu-pci" ];
   };
 
   enableOCR = true;
diff --git a/nixos/tests/cagebreak.nix b/nixos/tests/cagebreak.nix
index 1fef7cb57cfc..825ff9bfd0c7 100644
--- a/nixos/tests/cagebreak.nix
+++ b/nixos/tests/cagebreak.nix
@@ -35,9 +35,6 @@ in
     programs.xwayland.enable = true;
     security.polkit.enable = true;
     environment.systemPackages = [ pkgs.cagebreak pkgs.wayland-utils ];
-
-    # Need to switch to a different GPU driver than the default one (-vga std) so that Cagebreak can launch:
-    virtualisation.qemu.options = [ "-vga none -device virtio-gpu-pci" ];
   };
 
   enableOCR = true;
diff --git a/nixos/tests/mate-wayland.nix b/nixos/tests/mate-wayland.nix
index df39ead286e1..70d9ebb7fa80 100644
--- a/nixos/tests/mate-wayland.nix
+++ b/nixos/tests/mate-wayland.nix
@@ -21,9 +21,6 @@ import ./make-test-python.nix ({ pkgs, lib, ... }: {
     services.xserver.desktopManager.mate.enableWaylandSession = true;
 
     hardware.pulseaudio.enable = true;
-
-    # Need to switch to a different GPU driver than the default one (-vga std) so that wayfire can launch:
-    virtualisation.qemu.options = [ "-vga none -device virtio-gpu-pci" ];
   };
 
   enableOCR = true;
diff --git a/nixos/tests/phosh.nix b/nixos/tests/phosh.nix
index 78d6da31beee..a7c0413f6a8a 100644
--- a/nixos/tests/phosh.nix
+++ b/nixos/tests/phosh.nix
@@ -33,7 +33,6 @@ in {
       };
 
       virtualisation.resolution = { x = 720; y = 1440; };
-      virtualisation.qemu.options = [ "-vga none -device virtio-gpu-pci,xres=720,yres=1440" ];
     };
   };
 
diff --git a/nixos/tests/seatd.nix b/nixos/tests/seatd.nix
index 138a6cb1cf44..d8f447c93bb6 100644
--- a/nixos/tests/seatd.nix
+++ b/nixos/tests/seatd.nix
@@ -40,7 +40,6 @@ in
     '';
 
     hardware.opengl.enable = true;
-    virtualisation.qemu.options = [ "-vga none -device virtio-gpu-pci" ];
     services.seatd.enable = true;
   };
 
diff --git a/nixos/tests/sway.nix b/nixos/tests/sway.nix
index 185c5b1b0aa9..28503e370318 100644
--- a/nixos/tests/sway.nix
+++ b/nixos/tests/sway.nix
@@ -70,9 +70,6 @@ import ./make-test-python.nix ({ pkgs, lib, ... }: {
 
     # To test pinentry via gpg-agent:
     programs.gnupg.agent.enable = true;
-
-    # Need to switch to a different GPU driver than the default one (-vga std) so that Sway can launch:
-    virtualisation.qemu.options = [ "-vga none -device virtio-gpu-pci" ];
   };
 
   testScript = { nodes, ... }: ''
diff --git a/nixos/tests/tinywl.nix b/nixos/tests/tinywl.nix
index 9199866b57af..51efc1d6875d 100644
--- a/nixos/tests/tinywl.nix
+++ b/nixos/tests/tinywl.nix
@@ -29,9 +29,6 @@ import ./make-test-python.nix ({ pkgs, lib, ... }:
           touch /tmp/tinywl-exit-ok
         fi
       '';
-
-      # Switch to a different GPU driver (default: -vga std), otherwise TinyWL segfaults:
-      virtualisation.qemu.options = [ "-vga none -device virtio-gpu-pci" ];
     };
 
     testScript = { nodes, ... }: ''
