From: "Michael Paepcke" <git@paepcke.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] linux: enable CONFIG_SND_HDA_CODEC_CS8409: restrict kernel >=6.6
Date: Tue, 09 Jul 2024 08:55:34 +0000
Message-ID: <325788.patch.017415449a24@nixpkgs.nixlore.dev>
In-Reply-To: <325788@nixpkgs.nixlore.dev>
References: <325788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325788/commits/017415449a24dd846305fa34373223ae97265927
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 14d51d6ebc4021939b57dd2554bd75e1cba2ad1f)
---
 pkgs/os-specific/linux/kernel/common-config.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
index 723fceba3f5b..bce3d13ed032 100644
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -507,7 +507,7 @@ let
       # Support configuring jack functions via fw mechanism at boot
       SND_HDA_PATCH_LOADER = yes;
       SND_HDA_CODEC_CA0132_DSP = whenOlder "5.7" yes; # Enable DSP firmware loading on Creative Soundblaster Z/Zx/ZxR/Recon
-      SND_HDA_CODEC_CS8409 = module; # Cirrus Logic HDA Bridge CS8409
+      SND_HDA_CODEC_CS8409 = whenAtLeast "6.6" module; # Cirrus Logic HDA Bridge CS8409
       SND_OSSEMUL         = yes;
       SND_USB_CAIAQ_INPUT = yes;
       SND_USB_AUDIO_MIDI_V2 = whenAtLeast "6.5" yes;
