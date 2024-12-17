From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] linux/common-config: set NFS_FS=m
Date: Tue, 17 Dec 2024 21:40:12 +0000
Message-ID: <366004.patch.302184231402@nixpkgs.nixlore.dev>
In-Reply-To: <366004@nixpkgs.nixlore.dev>
References: <366004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366004/commits/302184231402c4b2e14bb2d8e648ac68509ac8c9
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is built in by default on aarch64, where the defconfig has a bad
habit of including way too much stuff.  It's particularly bad in this
case, because it prevents NFS_FSCACHE being set, because FSCACHE is a
module — for NFS_FSCACHE, both NFS and FSCACHE have to be built in, or
both have to be modules.
---
 pkgs/os-specific/linux/kernel/common-config.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
index 87ebea85695f..4706933cda91 100644
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -686,6 +686,7 @@ let
       NFSD_V4 = yes;
       NFSD_V4_SECURITY_LABEL = yes;
 
+      NFS_FS = module;
       NFS_FSCACHE = yes;
       NFS_SWAP = yes;
       NFS_V3_ACL = yes;
