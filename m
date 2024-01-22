From: "Jade Lovelace" <software@lfcode.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/33] nixos/tests: fix jool under network-online dep fix
Date: Mon, 22 Jan 2024 05:30:24 +0000
Message-ID: <282795.patch.2c9a5dd617de@nixpkgs.nixlore.dev>
In-Reply-To: <282795@nixpkgs.nixlore.dev>
References: <282795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282795/commits/2c9a5dd617de24467a34732ecaf83e3ef65ae354
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have genuinely no idea why this was necessary, and I suspect it could
be masking a race condition.
---
 nixos/tests/jool.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/tests/jool.nix b/nixos/tests/jool.nix
index 93575f07b1c8..417ef6dbfae1 100644
--- a/nixos/tests/jool.nix
+++ b/nixos/tests/jool.nix
@@ -197,6 +197,9 @@ in
 
       for node in [client, homeserver, server]:
         node.wait_for_unit("network-addresses-eth1.service")
+        # Ensure interfaces come up
+        node.systemctl("start network-online.target")
+        node.wait_for_unit("network-online.target")
 
       with subtest("Client can ping the WAN server"):
         router.wait_for_unit("jool-nat64-default.service")
