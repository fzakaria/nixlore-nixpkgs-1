From: "Jade Lovelace" <software@lfcode.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/33] nixos/tests: fix rsyncd under network-online dep fix
Date: Mon, 22 Jan 2024 05:30:20 +0000
Message-ID: <282795.patch.514a60605701@nixpkgs.nixlore.dev>
In-Reply-To: <282795@nixpkgs.nixlore.dev>
References: <282795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282795/commits/514a6060570196b82edf1dcc1b9c077067cdc436
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to be that the hosts are not reachable by each other if
network-online is not pulled in.
---
 nixos/tests/rsyncd.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/nixos/tests/rsyncd.nix b/nixos/tests/rsyncd.nix
index 44464e42f28d..2fe7d7c11ded 100644
--- a/nixos/tests/rsyncd.nix
+++ b/nixos/tests/rsyncd.nix
@@ -30,6 +30,13 @@ import ./make-test-python.nix ({ pkgs, ... }: {
     start_all()
     a.wait_for_unit("rsync")
     b.wait_for_unit("sockets.target")
+
+    # the network has to be "online" for the hosts to be reachable over IP
+    a.systemctl("start network-online.target")
+    b.systemctl("start network-online.target")
+    a.wait_for_unit("network-online.target")
+    b.wait_for_unit("network-online.target")
+
     b.succeed("rsync a::")
     a.succeed("rsync b::")
   '';
