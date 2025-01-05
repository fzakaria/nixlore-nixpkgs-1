From: "Ryan Seipp" <rseipp@ryanseipp.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux: enable netkit
Date: Sun, 05 Jan 2025 21:01:19 +0000
Message-ID: <371252.patch.67c5fd18e8e9@nixpkgs.nixlore.dev>
In-Reply-To: <371252@nixpkgs.nixlore.dev>
References: <371252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371252/commits/67c5fd18e8e957b48b3b62b081544f001d62fd8e
X-GitHub-Login: ryanseipp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/common-config.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
index 302325018eac..50ffaafc7e89 100644
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -309,6 +309,7 @@ let
         NET_L3_MASTER_DEV = option yes;
         NET_FOU_IP_TUNNELS = option yes;
         IP_NF_TARGET_REDIRECT = module;
+        NETKIT = whenAtLeast "6.7" yes;
 
         PPP_MULTILINK = yes; # PPP multilink support
         PPP_FILTER = yes;
