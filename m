From: "zzzsyyy" <me@zzzsy.top>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] xanmod-kernels: enable writeback throttling by default
Date: Sun, 19 May 2024 15:28:37 +0000
Message-ID: <312923.patch.57f37e2c8c5c@nixpkgs.nixlore.dev>
In-Reply-To: <312923@nixpkgs.nixlore.dev>
References: <312923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312923/commits/57f37e2c8c5ccd4780e234bd2b8ff55de44cf3ad
X-GitHub-Login: zzzsyyy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

follows commit https://gitlab.com/xanmod/linux/-/commit/c4933254169ad0cfc9164ed262361b9d50439e06
---
 pkgs/os-specific/linux/kernel/xanmod-kernels.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
index 971a5039e846..3135eefab984 100644
--- a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
+++ b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
@@ -45,9 +45,6 @@ let
       HZ = freeform "250";
       HZ_250 = yes;
       HZ_1000 = no;
-
-      # Disable writeback throttling by default
-      BLK_WBT_MQ = lib.mkOverride 60 no;
     };
 
     extraMeta = {
