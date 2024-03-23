From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] linux/common-config: reenable schedstats
Date: Sat, 23 Mar 2024 11:18:07 +0000
Message-ID: <298332.patch.e75a47315cbc@nixpkgs.nixlore.dev>
In-Reply-To: <298332@nixpkgs.nixlore.dev>
References: <298332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298332/commits/e75a47315cbce32f9b51002e83fdd001b8f50135
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Was disabled in dbdcb3fad435fc531e0bfc71e1b93cc0ff5b0882
for "powertop" kernel variants, which was then merged into default
kernels in 77a8ea6fbd474bca969371506ee663e1517. Not really sure why.
---
 pkgs/os-specific/linux/kernel/common-config.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
index f46f413f9e0a..337d44199d9f 100644
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -55,7 +55,7 @@ let
       DYNAMIC_DEBUG             = yes;
       DEBUG_STACK_USAGE         = no;
       RCU_TORTURE_TEST          = no;
-      SCHEDSTATS                = no;
+      SCHEDSTATS                = yes;
       DETECT_HUNG_TASK          = yes;
       CRASH_DUMP                = option no;
       # Easier debugging of NFS issues.
