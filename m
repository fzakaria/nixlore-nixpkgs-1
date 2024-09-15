From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] iproute2: apply patch for musl 1.2.5
Date: Sun, 15 Sep 2024 08:16:19 +0000
Message-ID: <342002.patch.3b828d6e135d@nixpkgs.nixlore.dev>
In-Reply-To: <342002@nixpkgs.nixlore.dev>
References: <342002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342002/commits/3b828d6e135d6c79173236dce23c37e261395902
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/iproute/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/os-specific/linux/iproute/default.nix b/pkgs/os-specific/linux/iproute/default.nix
index 44ccd7b07a4f..9420d374646e 100644
--- a/pkgs/os-specific/linux/iproute/default.nix
+++ b/pkgs/os-specific/linux/iproute/default.nix
@@ -24,6 +24,11 @@ stdenv.mkDerivation rec {
       url = "https://lore.kernel.org/netdev/20240712191209.31324-2-contact@hacktivis.me/raw";
       hash = "sha256-X5BYSZBxcvdjtX1069a1GfcpdoVd0loSAe4xTpbCipA=";
     })
+    (fetchurl {
+      name = "musl-basename.patch";
+      url = "https://lore.kernel.org/netdev/20240804161054.942439-1-dilfridge@gentoo.org/raw";
+      hash = "sha256-47obv6mIn/HO47lt47slpTAFDxiQ3U/voHKzIiIGCTM=";
+    })
   ];
 
   postPatch = ''
