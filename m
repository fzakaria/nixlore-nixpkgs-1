From: "Jade Lovelace" <software@lfcode.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/33] nixos/tests: fix systemd-bpf under network-online.target dep fix
Date: Mon, 22 Jan 2024 05:30:21 +0000
Message-ID: <282795.patch.da9fdd152720@nixpkgs.nixlore.dev>
In-Reply-To: <282795@nixpkgs.nixlore.dev>
References: <282795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282795/commits/da9fdd152720db9364b87ce2322c772517db8c12
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This one was waiting for systemd-networkd-wait-online.service, which is
appropriately not pulled in by the default target.
---
 nixos/tests/systemd-bpf.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/tests/systemd-bpf.nix b/nixos/tests/systemd-bpf.nix
index e11347a2a817..3bbd761e5e7e 100644
--- a/nixos/tests/systemd-bpf.nix
+++ b/nixos/tests/systemd-bpf.nix
@@ -31,6 +31,8 @@ import ./make-test-python.nix ({ lib, ... }: {
 
   testScript = ''
     start_all()
+    node1.systemctl("start network-online.target")
+    node2.systemctl("start network-online.target")
     node1.wait_for_unit("systemd-networkd-wait-online.service")
     node2.wait_for_unit("systemd-networkd-wait-online.service")
 
