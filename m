From: "Philipp Bartsch" <phil@grmr.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixosTests.fail2ban: extend test coverage
Date: Sun, 30 Mar 2025 18:50:01 +0000
Message-ID: <394697.patch.edd214d9cec5@nixpkgs.nixlore.dev>
In-Reply-To: <394697@nixpkgs.nixlore.dev>
References: <394697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394697/commits/edd214d9cec58226040616b37ba66d61b790a3ff
X-GitHub-Login: tnias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/fail2ban.nix | 31 +++++++++++++++++++++++++++++--
 1 file changed, 29 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/fail2ban.nix b/nixos/tests/fail2ban.nix
index 93cea3f37c90..43acfa54cf7a 100644
--- a/nixos/tests/fail2ban.nix
+++ b/nixos/tests/fail2ban.nix
@@ -7,13 +7,40 @@
       enable = true;
       bantime-increment.enable = true;
     };
-
     services.openssh.enable = true;
+    networking.nftables.enable = true;
+  };
+
+  nodes.client = _: {
+    environment.systemPackages = [
+      pkgs.sshpass
+      pkgs.libressl.nc
+    ];
+
   };
 
   testScript = ''
-    machine.wait_for_unit("multi-user.target")
+    start_all()
 
+    # Wait for everything to be ready.
+    machine.wait_for_unit("multi-user.target")
     machine.wait_for_unit("fail2ban")
+    machine.wait_for_unit("sshd")
+    client.wait_for_unit("multi-user.target")
+
+    client_addr = "2001:db8:1::1"
+    machine_addr = "2001:db8:1::2"
+
+    # Verify there is not ban and the port is reachable from the client.
+    machine.succeed(f"test 0 -eq $(fail2ban-client get sshd banned {client_addr})")
+    client.succeed(f"nc -w3 -z {machine_addr} 22")
+
+    # Cause authentication failure log entries.
+    for _ in range(2):
+      client.fail(f"sshpass -p 'wrongpassword' ssh -o StrictHostKeyChecking=no {machine_addr}")
+
+    # Verify there is a ban and the port is unreachable from the client.
+    machine.wait_until_succeeds(f"test 1 -eq $(fail2ban-client get sshd banned {client_addr})")
+    client.fail(f"nc -w3 -z {machine_addr} 22")
   '';
 }
