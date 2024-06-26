From: "Michael Paepcke" <git@paepcke.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] add kernel config for Cirrus Logic HDA Bridge (Apple iMac/MacBook))
Date: Wed, 26 Jun 2024 23:21:33 +0000
Message-ID: <322771.patch.e759c1f0ee11@nixpkgs.nixlore.dev>
In-Reply-To: <322771@nixpkgs.nixlore.dev>
References: <322771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322771/commits/e759c1f0ee1179f45ee27ef5b78c0ade821172c2
X-GitHub-Login: paepckehh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

add support for the Cirrus Logic HDA Bridge CS8409, this will alllow a lot of Apple Intel iMac & MacBook Computer to have sound out-of-the-box, tested on MacBookPro14,1

[closes issue:  https://github.com/NixOS/nixos-hardware/issues/688 ]
---
 pkgs/os-specific/linux/kernel/common-config.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
index 551d4cffbb92..d87e9dbfc881 100644
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -511,6 +511,7 @@ let
       # Support configuring jack functions via fw mechanism at boot
       SND_HDA_PATCH_LOADER = yes;
       SND_HDA_CODEC_CA0132_DSP = whenOlder "5.7" yes; # Enable DSP firmware loading on Creative Soundblaster Z/Zx/ZxR/Recon
+      SND_HDA_CODEC_CS8409 = yes; # Cirrus Logic HDA Bridge CS8409 
       SND_OSSEMUL         = yes;
       SND_USB_CAIAQ_INPUT = yes;
       SND_USB_AUDIO_MIDI_V2 = whenAtLeast "6.5" yes;
