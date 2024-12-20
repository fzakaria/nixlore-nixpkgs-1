From: "illustris" <rharikrishnan95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/hadoop: fix HBase
Date: Fri, 20 Dec 2024 06:54:50 +0000
Message-ID: <366732.patch.814015be43ea@nixpkgs.nixlore.dev>
In-Reply-To: <366732@nixpkgs.nixlore.dev>
References: <366732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366732/commits/814015be43ead7f61d0d3c9a7e9c4d17449021cc
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/cluster/hadoop/hbase.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/cluster/hadoop/hbase.nix b/nixos/modules/services/cluster/hadoop/hbase.nix
index 43b8ff79168d..1d63530406c2 100644
--- a/nixos/modules/services/cluster/hadoop/hbase.nix
+++ b/nixos/modules/services/cluster/hadoop/hbase.nix
@@ -57,7 +57,9 @@ let
       systemd.services."hbase-${lib.toLower name}" = {
         description = "HBase ${name}";
         wantedBy = [ "multi-user.target" ];
-        path = with cfg; [ hbase.package ] ++ optional (with cfg.hbase.master; enable && initHDFS) package;
+        path =
+          with cfg;
+          [ hbase.package ] ++ lib.optional (with cfg.hbase.master; enable && initHDFS) package;
         preStart = lib.mkIf (with cfg.hbase.master; enable && initHDFS) (
           lib.concatStringsSep "\n" (
             map (x: "HADOOP_USER_NAME=hdfs hdfs --config /etc/hadoop-conf ${x}") [
