From: "Onur C. Cakmak" <occ@occ.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Remove LimitNOFILE from containerd.service
Date: Tue, 21 May 2024 23:51:18 +0000
Message-ID: <313507.patch.d5c17f02fe2c@nixpkgs.nixlore.dev>
In-Reply-To: <313507@nixpkgs.nixlore.dev>
References: <313507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313507/commits/d5c17f02fe2c7ae079c79f7321921d7e185d7c3b
X-GitHub-Login: occ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having `LimitNOFILE=infinity` causes issues with various applications. This setting was removed by the upstream. See: https://github.com/containerd/containerd/commit/3ca39ef01608fdd44245c0173bf071682b3bfe3c.
---
 nixos/modules/virtualisation/containerd.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/virtualisation/containerd.nix b/nixos/modules/virtualisation/containerd.nix
index ea89a994b172..73fb9f3b55d2 100644
--- a/nixos/modules/virtualisation/containerd.nix
+++ b/nixos/modules/virtualisation/containerd.nix
@@ -84,7 +84,6 @@ in
         # "limits" defined below are adopted from upstream: https://github.com/containerd/containerd/blob/master/containerd.service
         LimitNPROC = "infinity";
         LimitCORE = "infinity";
-        LimitNOFILE = "infinity";
         TasksMax = "infinity";
         OOMScoreAdjust = "-999";
 
