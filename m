From: "justinas" <justinas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Consider using python3Full for home-assistant
Date: Mon, 23 Sep 2024 14:41:44 +0000
Message-ID: <341001.c2368493151@nixpkgs.nixlore.dev>
In-Reply-To: <341001@nixpkgs.nixlore.dev>
References: <341001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341001#issuecomment-2368493151
X-GitHub-Login: justinas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An update on the above: I patched out the constants that aioblescan was hard-erroring on:

```patch
diff --git a/aioblescan/aioblescan.py b/aioblescan/aioblescan.py
index 3845b91..b994eb4 100644
--- a/aioblescan/aioblescan.py
+++ b/aioblescan/aioblescan.py
@@ -28,6 +28,10 @@
 import socket, platform, asyncio
 from struct import pack, unpack, calcsize
 
+AF_BLUETOOTH = 31
+BTPROTO_HCI = 1
+SOL_HCI = 0
+HCI_FILTER = 2
 
 # A little bit of HCI
 HCI_COMMAND = 0x01
@@ -1688,13 +1692,13 @@ def create_bt_socket(interface=None):
     sock = None
     try:
         sock = socket.socket(
-            family=socket.AF_BLUETOOTH, type=socket.SOCK_RAW, proto=socket.BTPROTO_HCI
+            family=AF_BLUETOOTH, type=socket.SOCK_RAW, proto=BTPROTO_HCI
         )
         sock.setblocking(False)
         if platform.system() == "Linux":
             sock.setsockopt(
-                socket.SOL_HCI,
-                socket.HCI_FILTER,
+                SOL_HCI,
+                HCI_FILTER,
                 pack("IIIh2x", 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0),
             )  # type mask, event mask, event mask, opcode
             if not interface:
@@ -1712,8 +1716,8 @@ def create_bt_socket(interface=None):
             import ctypes, ctypes.util
 
             sock.setsockopt(
-                socket.SOL_HCI,
-                socket.HCI_FILTER,
+                SOL_HCI,
+                HCI_FILTER,
                 pack("IQ", 0x00000000, 0x2000000000000000),
             )  # type mask, event mask
             if not interface:
@@ -1729,7 +1733,7 @@ def create_bt_socket(interface=None):
 
             adr = SockaddrHci(
                 ctypes.sizeof(SockaddrHci),
-                socket.AF_BLUETOOTH,
+                AF_BLUETOOTH,
                 (interface + "hci").ljust(32, "\0").encode("utf-8"),
             )
             if (
```

but no luck, it is now probably hitting the root problem of bluetooth support not being available?

```
2024-09-23 14:40:55.495 ERROR (Thread-2) [custom_components.ble_monitor] HCIdump thread: OS error (hci0): [Errno None] error while attempting to bind on interface 0: None
```
