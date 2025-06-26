From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages_ham: fold into standard kernels
Date: Thu, 26 Jun 2025 07:21:39 +0000
Message-ID: <419546.c3007454057@nixpkgs.nixlore.dev>
In-Reply-To: <419546@nixpkgs.nixlore.dev>
References: <419546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419546#issuecomment-3007454057
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does CONFIG_HAMRADIO cause other things to be compiled in as built-ins?

No.  Here's the full config diff:

```diff
diff --git 1/nix/store/var29x3l804jm6k9aj9znn342m3ffl39-linux-config-6.15.3 2/nix/store/vgkc0ysim5lvp1lvmmnz85mgmgb4rr58-linux-config-6.15.3
index f29a0b59225c..626ebff2600c 100644
--- 1/nix/store/var29x3l804jm6k9aj9znn342m3ffl39-linux-config-6.15.3
+++ 2/nix/store/vgkc0ysim5lvp1lvmmnz85mgmgb4rr58-linux-config-6.15.3
@@ -2062,7 +2062,28 @@ CONFIG_NET_DROP_MONITOR=y
 # end of Network testing
 # end of Networking options
 
-# CONFIG_HAMRADIO is not set
+CONFIG_HAMRADIO=y
+
+#
+# Packet Radio protocols
+#
+CONFIG_AX25=m
+CONFIG_AX25_DAMA_SLAVE=y
+CONFIG_NETROM=m
+CONFIG_ROSE=m
+
+#
+# AX.25 network device drivers
+#
+CONFIG_MKISS=m
+CONFIG_6PACK=m
+CONFIG_BPQETHER=m
+CONFIG_BAYCOM_SER_FDX=m
+CONFIG_BAYCOM_SER_HDX=m
+CONFIG_BAYCOM_PAR=m
+CONFIG_YAM=m
+# end of AX.25 network device drivers
+
 CONFIG_CAN=m
 CONFIG_CAN_RAW=m
 CONFIG_CAN_BCM=m
```
