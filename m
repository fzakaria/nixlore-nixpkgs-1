From: "Rahul Rameshbabu" <sergeantsagara@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] linux: enable FF support for hid-nvidia-shield
Date: Thu, 17 Oct 2024 16:13:50 +0000
Message-ID: <349315.patch.5428b533108e@nixpkgs.nixlore.dev>
In-Reply-To: <349315@nixpkgs.nixlore.dev>
References: <349315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349315/commits/5428b533108e95aed923dae6a577bfd4a56a0902
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Enables FF support for 2017 NVIDIA SHIELD (Thunderstrike) controller.

Signed-off-by: Rahul Rameshbabu <sergeantsagara@protonmail.com>
(cherry picked from commit 75e9810da8a272e23eb81bb08d21c6d2e64a4ccb)
---
 pkgs/os-specific/linux/kernel/common-config.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
index 0d599e5e5aee..0fb93fa5e211 100644
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -973,6 +973,7 @@ let
       JOYSTICK_PSXPAD_SPI_FF = yes;
       LOGIG940_FF        = yes;
       NINTENDO_FF        = whenAtLeast "5.16" yes;
+      NVIDIA_SHIELD_FF   = whenAtLeast "6.5" yes;
       PLAYSTATION_FF     = whenAtLeast "5.12" yes;
       SONY_FF            = yes;
       SMARTJOYPLUS_FF    = yes;
