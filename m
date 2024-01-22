From: "Jade Lovelace" <software@lfcode.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/33] nixos/tests: fix kea under network-online fix
Date: Mon, 22 Jan 2024 05:30:17 +0000
Message-ID: <282795.patch.6f8433d43d9c@nixpkgs.nixlore.dev>
In-Reply-To: <282795@nixpkgs.nixlore.dev>
References: <282795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282795/commits/6f8433d43d9ccfcccc4360e154979f0300f34c03
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/kea.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/tests/kea.nix b/nixos/tests/kea.nix
index c8ecf771fa13..1dfb1195cfaa 100644
--- a/nixos/tests/kea.nix
+++ b/nixos/tests/kea.nix
@@ -178,6 +178,7 @@ import ./make-test-python.nix ({ pkgs, lib, ...}: {
   testScript = { ... }: ''
     start_all()
     router.wait_for_unit("kea-dhcp4-server.service")
+    client.systemctl("start systemd-networkd-wait-online.service")
     client.wait_for_unit("systemd-networkd-wait-online.service")
     client.wait_until_succeeds("ping -c 5 10.0.0.1")
     router.wait_until_succeeds("ping -c 5 10.0.0.3")
