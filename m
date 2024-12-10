From: "Pratham Patel" <prathampatel@thefossguy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Enable HDMI out on platforms using the RK3588 lineup of SoCs.
Date: Tue, 10 Dec 2024 11:53:36 +0000
Message-ID: <363886.patch.d150e2b28470@nixpkgs.nixlore.dev>
In-Reply-To: <363886@nixpkgs.nixlore.dev>
References: <363886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363886/commits/d150e2b28470e00fe4da945c652edf4af3848da9
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/common-config.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
index c77e8219989e..c2f89047b7b3 100644
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -499,6 +499,8 @@ let
     } // lib.optionalAttrs (stdenv.hostPlatform.system == "aarch64-linux") {
       # enable HDMI-CEC on RPi boards
       DRM_VC4_HDMI_CEC = yes;
+      # Enable HDMI out on platforms using the RK3588 lineup of SoCs.
+      ROCKCHIP_DW_HDMI_QP = whenAtLeast "6.13" yes;
     };
 
     # Enable Rust and features that depend on it
