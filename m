From: "Arian van Putten" <arian.vanputten@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.ena: 2.12.3->2.13.0
Date: Mon, 14 Oct 2024 07:44:37 +0000
Message-ID: <348471.patch.d566d7927c08@nixpkgs.nixlore.dev>
In-Reply-To: <348471@nixpkgs.nixlore.dev>
References: <348471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348471/commits/d566d7927c0892c3b780866e3d803a4e97210c93
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...001-workaround-patch-for-kernel-6.10.patch | 82 -------------------
 pkgs/os-specific/linux/ena/default.nix        |  9 +-
 2 files changed, 2 insertions(+), 89 deletions(-)
 delete mode 100644 pkgs/os-specific/linux/ena/0001-workaround-patch-for-kernel-6.10.patch

diff --git a/pkgs/os-specific/linux/ena/0001-workaround-patch-for-kernel-6.10.patch b/pkgs/os-specific/linux/ena/0001-workaround-patch-for-kernel-6.10.patch
deleted file mode 100644
index ae684d9be234..000000000000
--- a/pkgs/os-specific/linux/ena/0001-workaround-patch-for-kernel-6.10.patch
+++ /dev/null
@@ -1,82 +0,0 @@
-From 4ff06a845979bd65e672ff4ab09f5310c681e13b Mon Sep 17 00:00:00 2001
-From: Arthur Kiyanovski <akiyano@amazon.com>
-Date: Tue, 30 Jul 2024 05:06:14 +0000
-Subject: [PATCH] workaround patch for kernel 6.10
-
-Signed-off-by: Arthur Kiyanovski <akiyano@amazon.com>
----
- kernel/linux/ena/config/test_defs.sh | 12 ++++++++++++
- kernel/linux/ena/ena_xdp.c           |  5 ++---
- kernel/linux/ena/kcompat.h           | 12 +++++++++++-
- 3 files changed, 25 insertions(+), 4 deletions(-)
-
-diff --git a/kernel/linux/ena/config/test_defs.sh b/kernel/linux/ena/config/test_defs.sh
-index f8951c3..0cf366b 100755
---- a/kernel/linux/ena/config/test_defs.sh
-+++ b/kernel/linux/ena/config/test_defs.sh
-@@ -60,3 +60,15 @@ try_compile_async "#include <linux/etherdevice.h>"       \
-                   "ENA_HAVE_ETH_HW_ADDR_SET"             \
-                   ""                                     \
-                   "5.15.0 <= LINUX_VERSION_CODE"
-+
-+try_compile_async "#include <net/xdp_sock_drv.h>"        \
-+                  "xsk_buff_dma_sync_for_cpu(NULL);"     \
-+                  "ENA_XSK_BUFF_DMA_SYNC_SINGLE_ARG"     \
-+                  ""                                     \
-+                  "6.10.0 <= LINUX_VERSION_CODE"
-+
-+try_compile_async "#include <linux/skbuff.h>"            \
-+                  "__napi_alloc_skb(NULL, 0, 0);"        \
-+                  "ENA_NAPI_ALLOC_SKB_EXPLICIT_GFP_MASK" \
-+                  ""                                     \
-+                  "6.10.0 > LINUX_VERSION_CODE"
-diff --git a/kernel/linux/ena/ena_xdp.c b/kernel/linux/ena/ena_xdp.c
-index 204389f..ecbaa9f 100644
---- a/kernel/linux/ena/ena_xdp.c
-+++ b/kernel/linux/ena/ena_xdp.c
-@@ -746,9 +746,8 @@ static struct sk_buff *ena_xdp_rx_skb_zc(struct ena_ring *rx_ring, struct xdp_bu
- 	data_addr = xdp->data;
- 
- 	/* allocate a skb to store the frags */
--	skb = __napi_alloc_skb(rx_ring->napi,
--			       headroom + data_len,
--			       GFP_ATOMIC | __GFP_NOWARN);
-+	skb = napi_alloc_skb(rx_ring->napi,
-+			     headroom + data_len);
- 	if (unlikely(!skb)) {
- 		ena_increase_stat(&rx_ring->rx_stats.skb_alloc_fail, 1,
- 				  &rx_ring->syncp);
-diff --git a/kernel/linux/ena/kcompat.h b/kernel/linux/ena/kcompat.h
-index 6d5a069..7511087 100644
---- a/kernel/linux/ena/kcompat.h
-+++ b/kernel/linux/ena/kcompat.h
-@@ -998,10 +998,11 @@ static inline bool ktime_after(const ktime_t cmp1, const ktime_t cmp2)
- #if (LINUX_VERSION_CODE < KERNEL_VERSION(3, 19, 0)) && \
- 	!(RHEL_RELEASE_CODE && \
- 	(RHEL_RELEASE_CODE >= RHEL_RELEASE_VERSION(7, 2)))
-+#define ENA_KCOMAPT_NAPI_ALLOC_SKB
- static inline struct sk_buff *napi_alloc_skb(struct napi_struct *napi,
- 					     unsigned int length)
- {
--	return netdev_alloc_skb_ip_align(napi->dev, length);
-+	return __netdev_alloc_skb_ip_align(napi->dev, length, GFP_ATOMIC | __GFP_NOWARN);
- }
- #endif
- 
-@@ -1150,4 +1151,13 @@ static inline int irq_update_affinity_hint(unsigned int irq, const struct cpumas
- #define ethtool_puts ethtool_sprintf
- #endif /* ENA_HAVE_ETHTOOL_PUTS */
- 
-+#ifdef ENA_XSK_BUFF_DMA_SYNC_SINGLE_ARG
-+#include <net/xdp_sock_drv.h>
-+#define xsk_buff_dma_sync_for_cpu(xdp, xsk_pool) xsk_buff_dma_sync_for_cpu(xdp)
-+#endif /* ENA_XSK_BUFF_DMA_SYNC_SINGLE_ARG */
-+
-+#if defined(ENA_NAPI_ALLOC_SKB_EXPLICIT_GFP_MASK) && !defined(ENA_KCOMAPT_NAPI_ALLOC_SKB)
-+#define napi_alloc_skb(napi, len) __napi_alloc_skb(napi, len, GFP_ATOMIC | __GFP_NOWARN)
-+#endif /* ENA_NAPI_ALLOC_SKB_EXPLICIT_GFP_MASK && !ENA_KCOMAPT_NAPI_ALLOC_SKB*/
-+
- #endif /* _KCOMPAT_H_ */
--- 
-2.40.1
-
diff --git a/pkgs/os-specific/linux/ena/default.nix b/pkgs/os-specific/linux/ena/default.nix
index 90167977cf5c..6e6e5d7444cc 100644
--- a/pkgs/os-specific/linux/ena/default.nix
+++ b/pkgs/os-specific/linux/ena/default.nix
@@ -6,14 +6,14 @@
 }:
 
 stdenv.mkDerivation rec {
-  version = "2.12.3";
+  version = "2.13.0";
   name = "ena-${version}-${kernel.version}";
 
   src = fetchFromGitHub {
     owner = "amzn";
     repo = "amzn-drivers";
     rev = "ena_linux_${version}";
-    hash = "sha256-F8vDPPwO0PnGXhqt0EeT4m/+d8w/rjMHWRV3RYC/wVQ=";
+    hash = "sha256-uYWKu9M/5PcHV4WdMSi0f29S7KnQft67dgjdN0AS1d8=";
   };
 
   hardeningDisable = [ "pic" ];
@@ -23,11 +23,6 @@ stdenv.mkDerivation rec {
 
   env.KERNEL_BUILD_DIR = "${kernel.dev}/lib/modules/${kernel.modDirVersion}/build";
 
-  patches = [
-    # https://github.com/amzn/amzn-drivers/issues/313
-    ./0001-workaround-patch-for-kernel-6.10.patch
-  ];
-
   configurePhase = ''
     runHook preConfigure
     cd kernel/linux/ena
