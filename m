From: "Bogdan V" <192880462+bogdan0x17@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yt6801: fix build on kernel 6.15
Date: Wed, 11 Jun 2025 18:37:18 +0000
Message-ID: <415915.patch.29102ba3bf7a@nixpkgs.nixlore.dev>
In-Reply-To: <415915@nixpkgs.nixlore.dev>
References: <415915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415915/commits/29102ba3bf7a23cafdab4f8534811f86d8a57296
X-GitHub-Login: bogdan0x17
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/yt6801/default.nix     |  4 +++
 .../linux/yt6801/kernel_6.15_fix.patch        | 28 +++++++++++++++++++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/os-specific/linux/yt6801/kernel_6.15_fix.patch

diff --git a/pkgs/os-specific/linux/yt6801/default.nix b/pkgs/os-specific/linux/yt6801/default.nix
index 781c81a7d2ce..465d43b17486 100644
--- a/pkgs/os-specific/linux/yt6801/default.nix
+++ b/pkgs/os-specific/linux/yt6801/default.nix
@@ -28,6 +28,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = kernel.moduleBuildDependencies ++ [ kmod ];
 
+  patches = lib.optionals (lib.versionAtLeast kernel.version "6.15") [
+    ./kernel_6.15_fix.patch
+  ];
+
   postPatch = ''
     substituteInPlace src/Makefile \
       --replace-fail "sudo ls -l" "ls -l" \
diff --git a/pkgs/os-specific/linux/yt6801/kernel_6.15_fix.patch b/pkgs/os-specific/linux/yt6801/kernel_6.15_fix.patch
new file mode 100644
index 000000000000..1c3d1499f727
--- /dev/null
+++ b/pkgs/os-specific/linux/yt6801/kernel_6.15_fix.patch
@@ -0,0 +1,28 @@
+diff --git a/src/fuxi-gmac-net.c b/src/fuxi-gmac-net.c
+index d5baa9c..1667cc9 100755
+--- a/src/fuxi-gmac-net.c
++++ b/src/fuxi-gmac-net.c
+@@ -870,9 +870,9 @@ static void fxgmac_stop_timers(struct fxgmac_pdata *pdata)
+             if (!channel->tx_ring)
+                 break;
+ 
+-            del_timer_sync(&channel->tx_timer);
++            timer_delete_sync(&channel->tx_timer);
+ #if FXGMAC_TX_HANG_TIMER_ENABLED
+-            del_timer_sync(&channel->tx_hang_timer);
++            timer_delete_sync(&channel->tx_hang_timer);
+             channel->tx_hang_timer_active = 0;
+ #endif
+         }
+diff --git a/src/fuxi-gmac-phy.c b/src/fuxi-gmac-phy.c
+index b2e9455..8123d41 100755
+--- a/src/fuxi-gmac-phy.c
++++ b/src/fuxi-gmac-phy.c
+@@ -368,6 +368,6 @@ int fxgmac_phy_timer_init(struct fxgmac_pdata *pdata)
+ 
+ void fxgmac_phy_timer_destroy(struct fxgmac_pdata *pdata)
+ {
+-    del_timer_sync(&pdata->expansion.phy_poll_tm);
++    timer_delete_sync(&pdata->expansion.phy_poll_tm);
+     DPRINTK("fxgmac_phy_timer removed\n");
+ }
