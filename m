From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] k3s: drop bridge-utils
Date: Sat, 12 Dec 2026 04:08:38 +0000
Message-ID: <601159.patch.5c464287b75f@nixpkgs.nixlore.dev>
In-Reply-To: <601159@nixpkgs.nixlore.dev>
References: <601159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601159/commits/5c464287b75f617458a7b58c162684c03f69db12
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Kubernetes removed kubelet code that called brctl in 2016. Neither k3s
nor its vendored dependencies use it.
---
 pkgs/applications/networking/cluster/k3s/builder.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/applications/networking/cluster/k3s/builder.nix b/pkgs/applications/networking/cluster/k3s/builder.nix
index 3508e78453e4..cd1a6c8b2644 100644
--- a/pkgs/applications/networking/cluster/k3s/builder.nix
+++ b/pkgs/applications/networking/cluster/k3s/builder.nix
@@ -45,7 +45,6 @@ lib:
 # versions in the future, or customize this one further.
 {
   bash,
-  bridge-utils,
   btrfs-progs,
   buildGoModule,
   conntrack-tools,
@@ -424,7 +423,6 @@ buildGoModule (finalAttrs: {
     nftables
     iproute2
     ipset
-    bridge-utils
     ethtool
     util-linuxMinimal # kubelet wants 'nsenter' and 'mount' from util-linux: https://github.com/kubernetes/kubernetes/issues/26093#issuecomment-705994388
     conntrack-tools
