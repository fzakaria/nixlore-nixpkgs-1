From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rke2: drop bridge-utils
Date: Sat, 12 Dec 2026 04:08:39 +0000
Message-ID: <601159.patch.205c4c246314@nixpkgs.nixlore.dev>
In-Reply-To: <601159@nixpkgs.nixlore.dev>
References: <601159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601159/commits/205c4c24631462cf0f62cc38cca43cb0029ecee5
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Kubernetes removed kubelet code that called brctl in 2016. Neither rke2
nor its vendored dependencies use it.
---
 pkgs/applications/networking/cluster/rke2/builder.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/applications/networking/cluster/rke2/builder.nix b/pkgs/applications/networking/cluster/rke2/builder.nix
index 620aedb745ae..1410ba1a88b1 100644
--- a/pkgs/applications/networking/cluster/rke2/builder.nix
+++ b/pkgs/applications/networking/cluster/rke2/builder.nix
@@ -33,7 +33,6 @@ lib:
   ethtool,
   socat,
   iptables,
-  bridge-utils,
   iproute2,
   kmod,
   lvm2,
@@ -91,7 +90,6 @@ buildGoModule (finalAttrs: {
     ethtool # ethtool
     socat # socat
     iptables # iptables iptables-restore iptables-save
-    bridge-utils # brctl
     iproute2 # ip tc
     kmod # modprobe
     lvm2 # dmsetup
