From: "thillux" <thillux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] frr: 10.1 -> 10.2.1, libyang: 2.1.148 -> 3.4.2
Date: Mon, 06 Jan 2025 09:36:47 +0000
Message-ID: <365164.c2572728393@nixpkgs.nixlore.dev>
In-Reply-To: <365164@nixpkgs.nixlore.dev>
References: <365164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365164#issuecomment-2572728393
X-GitHub-Login: thillux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The frr test is no longer working. After you fixed it with something like:

```diff
diff --git a/nixos/tests/frr.nix b/nixos/tests/frr.nix
index f4cd68c9d315..21e61bd768aa 100644
--- a/nixos/tests/frr.nix
+++ b/nixos/tests/frr.nix
@@ -12,6 +12,10 @@ import ./make-test-python.nix (
     ifAddr = node: iface: (pkgs.lib.head node.networking.interfaces.${iface}.ipv4.addresses).address;
 
     ospfConf1 = ''
+      interface eth2
+        ip ospf hello-interval 1
+        ip ospf dead-interval 5
+      !
       router ospf
         network 192.168.0.0/16 area 0
     '';

```

LGTM.
