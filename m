From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "linux/common-config: Enable PWM support"
Date: Sun, 07 Apr 2024 18:26:56 +0000
Message-ID: <302400.patch.0b86a72ed866@nixpkgs.nixlore.dev>
In-Reply-To: <302400@nixpkgs.nixlore.dev>
References: <302400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302400/commits/0b86a72ed866ccf3e07b6dbecff93b7b640e699f
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 7ff489741457ed9b16ba6634951c5040dda8a455.
---
 pkgs/os-specific/linux/kernel/common-config.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
index 9bc74b4eb848..7e47a07f9604 100644
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -126,9 +126,6 @@ let
       # GPIO power management
       POWER_RESET_GPIO                 = option yes;
       POWER_RESET_GPIO_RESTART         = option yes;
-
-      # Enable Pulse-Width-Modulation support, commonly used for fan and backlight.
-      PWM                              = yes;
     } // optionalAttrs (stdenv.hostPlatform.isx86) {
       INTEL_IDLE                       = yes;
       INTEL_RAPL                       = whenAtLeast "5.3" module;
