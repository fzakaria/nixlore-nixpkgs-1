From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lkl: add CONFIG_BRIDGE to the config when firewall support is enabled
Date: Sun, 09 Feb 2025 17:50:35 +0000
Message-ID: <380686.patch.89c20fb34cc0@nixpkgs.nixlore.dev>
In-Reply-To: <380686@nixpkgs.nixlore.dev>
References: <380686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380686/commits/89c20fb34cc045d484e6f43f651e922442d999fd
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without this, the ruleset check fails on nftables rulesets that use the
bridge family.
---
 .../virtualization/lkl/lkl-defconfig-enable-nftables             | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/virtualization/lkl/lkl-defconfig-enable-nftables b/pkgs/applications/virtualization/lkl/lkl-defconfig-enable-nftables
index 4491aef6a012..2de3bc662ee0 100644
--- a/pkgs/applications/virtualization/lkl/lkl-defconfig-enable-nftables
+++ b/pkgs/applications/virtualization/lkl/lkl-defconfig-enable-nftables
@@ -233,3 +233,4 @@ CONFIG_NFT_SYNPROXY=y
 CONFIG_NFT_TPROXY=y
 CONFIG_NFT_TUNNEL=y
 CONFIG_NFT_XFRM=y
+CONFIG_BRIDGE=y
