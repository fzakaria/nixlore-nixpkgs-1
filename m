From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/sd-card: explicitly set core_freq for rpi 3 Contrary to the official documentation, setting only enable_uart=1 will not fix VPU core clock frequency for Raspberry Pi 3, which cause the mini UART serial output to be garbaled. Manually setting core_freq to the documented value 250 resolves the issue.
Date: Thu, 25 Apr 2024 07:22:28 +0000
Message-ID: <306724.patch.f6ad69af7eba@nixpkgs.nixlore.dev>
In-Reply-To: <306724@nixpkgs.nixlore.dev>
References: <306724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306724/commits/f6ad69af7ebaf72e03849cd3a3420b11ca5e3b71
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/installer/sd-card/sd-image-aarch64.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/installer/sd-card/sd-image-aarch64.nix b/nixos/modules/installer/sd-card/sd-image-aarch64.nix
index cf01005fdc8a..d68678b85aee 100644
--- a/nixos/modules/installer/sd-card/sd-image-aarch64.nix
+++ b/nixos/modules/installer/sd-card/sd-image-aarch64.nix
@@ -24,6 +24,9 @@
         [pi3]
         kernel=u-boot-rpi3.bin
 
+        # Otherwise the serial output will be garbled.
+        core_freq=250
+
         [pi02]
         kernel=u-boot-rpi3.bin
 
