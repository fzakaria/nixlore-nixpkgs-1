From: "Shawn8901" <shawn8901@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Revert "linux_xanmod: set RCU_BOOST_DELAY to 100ms"
Date: Wed, 14 Aug 2024 17:54:32 +0000
Message-ID: <334679.patch.efc6a51e7476@nixpkgs.nixlore.dev>
In-Reply-To: <334679@nixpkgs.nixlore.dev>
References: <334679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334679/commits/efc6a51e74762c3d69368ca61157570d34aa16ad
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 5e098f6fac47182cb512346b9a11f1a9338b6ce1.

Follows https://gitlab.com/xanmod/linux/-/commit/5cf7ba43e60b31229d3bb5c83b64b5a5a981f681
---
 pkgs/os-specific/linux/kernel/xanmod-kernels.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
index 875a5e1f87b9..04be8b131111 100644
--- a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
+++ b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
@@ -52,7 +52,7 @@ let
       RCU_FANOUT = freeform "64";
       RCU_FANOUT_LEAF = freeform "16";
       RCU_BOOST = yes;
-      RCU_BOOST_DELAY = freeform "100";
+      RCU_BOOST_DELAY = freeform "0";
       RCU_EXP_KTHREAD = yes;
     };
 
