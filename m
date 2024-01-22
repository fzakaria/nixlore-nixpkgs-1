From: "Jade Lovelace" <software@lfcode.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/33] nixos/tests: fix systemd-networkd under network-online fix
Date: Mon, 22 Jan 2024 05:30:16 +0000
Message-ID: <282795.patch.4697f758a8c5@nixpkgs.nixlore.dev>
In-Reply-To: <282795@nixpkgs.nixlore.dev>
References: <282795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282795/commits/4697f758a8c51832b4524032f423c03ef4e5ac72
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/systemd-networkd.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/tests/systemd-networkd.nix b/nixos/tests/systemd-networkd.nix
index 6b241b93d511..1a3c27c8c22d 100644
--- a/nixos/tests/systemd-networkd.nix
+++ b/nixos/tests/systemd-networkd.nix
@@ -88,7 +88,9 @@ in import ./make-test-python.nix ({pkgs, ... }: {
   };
 testScript = ''
     start_all()
+    node1.systemctl("start network-online.target")
     node1.wait_for_unit("systemd-networkd-wait-online.service")
+    node2.systemctl("start network-online.target")
     node2.wait_for_unit("systemd-networkd-wait-online.service")
 
     # ================================
