From: "illustris" <rharikrishnan95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] nixos/hadoop: fix failing hdfs test
Date: Fri, 13 Dec 2024 18:51:02 +0000
Message-ID: <364992.patch.b1e4a232f4c5@nixpkgs.nixlore.dev>
In-Reply-To: <364992@nixpkgs.nixlore.dev>
References: <364992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364992/commits/b1e4a232f4c59daed94234f41b847bb91afcb94a
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/hadoop/hdfs.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/tests/hadoop/hdfs.nix b/nixos/tests/hadoop/hdfs.nix
index 45206eefa6c2..31b02964b4c6 100644
--- a/nixos/tests/hadoop/hdfs.nix
+++ b/nixos/tests/hadoop/hdfs.nix
@@ -36,6 +36,7 @@ import ../make-test-python.nix (
         datanode =
           { pkgs, ... }:
           {
+            virtualisation.diskSize = 4096;
             services.hadoop = {
               inherit package;
               hdfs.datanode = {
