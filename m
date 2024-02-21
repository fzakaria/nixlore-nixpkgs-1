From: "zzywysm" <zzy@zzywysm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux: CONFIG_NET_SCH_FQ_CODEL=y
Date: Wed, 21 Feb 2024 20:04:35 +0000
Message-ID: <290483.patch.112aa1767571@nixpkgs.nixlore.dev>
In-Reply-To: <290483@nixpkgs.nixlore.dev>
References: <290483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290483/commits/112aa1767571480d31141a136801000a645236bf
X-GitHub-Login: zzywysm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Beginning in 2014, systemd sets the default qdisc to fq_codel,
in order to fight off the general scourge of internet bufferbloat.

https://github.com/systemd/systemd/commit/e6c253e363dee77ef7e5c5f44c4ca55cded3fd47

At the moment this gets built as a module, but since at least 99%
of NixOS users are not going to change their qdisc, let's build
this code into the kernel and save the disk I/O at boot of loading
another kernel module.

Signed-off-by: zzywysm <zzy@zzywysm.com>
---
 pkgs/os-specific/linux/kernel/common-config.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
index a66996b6c143..f6c7f476d172 100644
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -213,6 +213,9 @@ let
       NET_CLS_BPF                 = module;
       NET_ACT_BPF                 = module;
       NET_SCHED                   = yes;
+      # fq_codel has been the default qdisc in systemd since 2014:
+      # https://github.com/systemd/systemd/commit/e6c253e363dee77ef7e5c5f44c4ca55cded3fd47
+      NET_SCH_FQ_CODEL            = yes;
       L2TP_V3                     = yes;
       L2TP_IP                     = module;
       L2TP_ETH                    = module;
