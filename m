From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/tests/mate-wayland: Don't enable Pulseaudio
Date: Sat, 07 Sep 2024 08:42:34 +0000
Message-ID: <340274.patch.dc1c788778d7@nixpkgs.nixlore.dev>
In-Reply-To: <340274@nixpkgs.nixlore.dev>
References: <340274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340274/commits/dc1c788778d78aaf5ac31a62de26a66dd81d8884
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes "Using PipeWire as the sound server conflicts with PulseAudio".
---
 nixos/tests/mate-wayland.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/nixos/tests/mate-wayland.nix b/nixos/tests/mate-wayland.nix
index e5c96d2af747..563f735c803a 100644
--- a/nixos/tests/mate-wayland.nix
+++ b/nixos/tests/mate-wayland.nix
@@ -20,8 +20,6 @@ import ./make-test-python.nix ({ pkgs, lib, ... }: {
     };
     services.xserver.desktopManager.mate.enableWaylandSession = true;
 
-    hardware.pulseaudio.enable = true;
-
     # Need to switch to a different GPU driver than the default one (-vga std) so that wayfire can launch:
     virtualisation.qemu.options = [ "-vga none -device virtio-gpu-pci" ];
   };
