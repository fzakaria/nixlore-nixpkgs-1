From: "illustris" <rharikrishnan95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixosTests.hadoop.hbase: fix race condition
Date: Sun, 16 Mar 2025 15:01:25 +0000
Message-ID: <390403.patch.6709f7cea35d@nixpkgs.nixlore.dev>
In-Reply-To: <390403@nixpkgs.nixlore.dev>
References: <390403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390403/commits/6709f7cea35d58593694676e92c77e92de0387be
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/hadoop/hbase.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/tests/hadoop/hbase.nix b/nixos/tests/hadoop/hbase.nix
index efc85c869bf9..f6eb1f7e759a 100644
--- a/nixos/tests/hadoop/hbase.nix
+++ b/nixos/tests/hadoop/hbase.nix
@@ -116,6 +116,9 @@ import ../make-test-python.nix (
       zookeeper.wait_for_unit("zookeeper")
       zookeeper.wait_for_open_port(2181)
 
+      # wait for HDFS cluster to be RW
+      datanode.succeed("sudo -u hdfs hdfs dfsadmin -safemode wait")
+
       # wait for HBase to start up
       master.wait_for_unit("hbase-master")
       regionserver.wait_for_unit("hbase-regionserver")
