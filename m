From: "Matei Dibu" <contact@mateidibu.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] klipper-firmware: also copy uf2 firmware
Date: Mon, 22 Jul 2024 12:46:54 +0000
Message-ID: <329146.patch.a156597b00f5@nixpkgs.nixlore.dev>
In-Reply-To: <329146@nixpkgs.nixlore.dev>
References: <329146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329146/commits/a156597b00f573e81448a2249f8ba96aba3cabfc
X-GitHub-Login: matdibu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

klipper.uf2 is used by rp2040
---
 pkgs/servers/klipper/klipper-firmware.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/klipper/klipper-firmware.nix b/pkgs/servers/klipper/klipper-firmware.nix
index 2f40c6fd86a4..53a57279a364 100644
--- a/pkgs/servers/klipper/klipper-firmware.nix
+++ b/pkgs/servers/klipper/klipper-firmware.nix
@@ -48,6 +48,7 @@
     cp ./.config $out/config
     cp out/klipper.bin $out/ || true
     cp out/klipper.elf $out/ || true
+    cp out/klipper.uf2 $out/ || true
   '';
 
   dontFixup = true;
