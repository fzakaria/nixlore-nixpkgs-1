From: "Sarah Brofeldt" <sarah@qtr.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tests/ceph: test ceph-exporter
Date: Wed, 09 Oct 2024 09:12:14 +0000
Message-ID: <347448.patch.360521be10eb@nixpkgs.nixlore.dev>
In-Reply-To: <347448@nixpkgs.nixlore.dev>
References: <347448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347448/commits/360521be10ebb2560516e53f9387719c106be3e6
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/ceph-multi-node.nix | 25 +++++++++++++++++++++++++
 1 file changed, 25 insertions(+)

diff --git a/nixos/tests/ceph-multi-node.nix b/nixos/tests/ceph-multi-node.nix
index b1352a4bc8f4..dd6ff40f315f 100644
--- a/nixos/tests/ceph-multi-node.nix
+++ b/nixos/tests/ceph-multi-node.nix
@@ -75,6 +75,10 @@ let
       enable = true;
       daemons = [ cfg.monA.name ];
     };
+    exporter = {
+      enable = true;
+      daemons = [ "exporter" ];
+    };
   }; };
 
   networkOsd = osd: {
@@ -92,6 +96,10 @@ let
       enable = true;
       daemons = [ osd.name ];
     };
+    exporter = {
+      enable = true;
+      daemons = [ "exporter" ];
+    };
   }; };
 
   # Following deployment is based on the manual deployment described here:
@@ -133,12 +141,24 @@ let
     monA.wait_until_succeeds("ceph -s | grep 'quorum ${cfg.monA.name}'")
     monA.wait_until_succeeds("ceph -s | grep 'mgr: ${cfg.monA.name}(active,'")
 
+    # Start the ceph-exporter daemon
+    monA.succeed(
+        "ceph auth get-or-create client.exporter mon 'allow profile ceph-exporter' mgr 'allow r' osd 'allow r' mds 'allow r' > /etc/ceph/ceph.client.exporter.keyring",
+        "systemctl start ceph-exporter.target"
+    )
+
     # Send the admin keyring to the OSD machines
     monA.succeed("cp /etc/ceph/ceph.client.admin.keyring /tmp/shared")
     osd0.succeed("cp /tmp/shared/ceph.client.admin.keyring /etc/ceph")
     osd1.succeed("cp /tmp/shared/ceph.client.admin.keyring /etc/ceph")
     osd2.succeed("cp /tmp/shared/ceph.client.admin.keyring /etc/ceph")
 
+    # Send the exporter keyring to the OSD machines
+    monA.succeed("cp /etc/ceph/ceph.client.exporter.keyring /tmp/shared")
+    osd0.succeed("cp /tmp/shared/ceph.client.exporter.keyring /etc/ceph")
+    osd1.succeed("cp /tmp/shared/ceph.client.exporter.keyring /etc/ceph")
+    osd2.succeed("cp /tmp/shared/ceph.client.exporter.keyring /etc/ceph")
+
     # Bootstrap OSDs
     osd0.succeed(
         "mkfs.xfs /dev/vdb",
@@ -205,6 +225,11 @@ let
         "ceph osd pool delete multi-node-other-test multi-node-other-test --yes-i-really-really-mean-it",
     )
 
+    # Check that the exporter has osd usage data
+
+    osd1.succeed("systemctl start ceph-exporter.target")
+    osd1.wait_until_succeeds("curl localhost:9926/metrics | grep 'ceph_osd_stat_bytes_used'")
+
     # Shut down ceph on all machines in a very unpolite way
     monA.crash()
     osd0.crash()
