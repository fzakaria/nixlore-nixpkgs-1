From: "Michael Paepcke" <git@paepcke.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] linux: enable CONFIG_SND_HDA_CODEC_CS8409: restrict kernel >=6.6
Date: Thu, 27 Jun 2024 17:13:32 +0000
Message-ID: <322968.patch.14d51d6ebc40@nixpkgs.nixlore.dev>
In-Reply-To: <322968@nixpkgs.nixlore.dev>
References: <322968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322968/commits/14d51d6ebc4021939b57dd2554bd75e1cba2ad1f
X-GitHub-Login: paepckehh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/common-config.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
index e15ff79536a4..1e2795ffb6b6 100644
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -511,7 +511,7 @@ let
       # Support configuring jack functions via fw mechanism at boot
       SND_HDA_PATCH_LOADER = yes;
       SND_HDA_CODEC_CA0132_DSP = whenOlder "5.7" yes; # Enable DSP firmware loading on Creative Soundblaster Z/Zx/ZxR/Recon
-      SND_HDA_CODEC_CS8409 = module; # Cirrus Logic HDA Bridge CS8409
+      SND_HDA_CODEC_CS8409 = whenAtLeast "6.6" module; # Cirrus Logic HDA Bridge CS8409
       SND_OSSEMUL         = yes;
       SND_USB_CAIAQ_INPUT = yes;
       SND_USB_AUDIO_MIDI_V2 = whenAtLeast "6.5" yes;
