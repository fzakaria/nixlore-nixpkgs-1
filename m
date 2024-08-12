From: "benaryorg" <binary@benary.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/ceph: lower memory requirements for tests
Date: Mon, 12 Aug 2024 17:54:59 +0000
Message-ID: <334192.patch.308a74b8cee1@nixpkgs.nixlore.dev>
In-Reply-To: <334192@nixpkgs.nixlore.dev>
References: <334192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334192/commits/308a74b8cee1179750ac1a8d6deb9c5faac350ed
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The defaults for Ceph OSDs are usually in the mid single digit Gibibyte range, which runs into some issues with the 1GiB memory test VMs.
The changes to the OSD memory usage should fix most test failures.

Signed-off-by: benaryorg <binary@benary.org>
---
 nixos/tests/ceph-single-node-bluestore.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/nixos/tests/ceph-single-node-bluestore.nix b/nixos/tests/ceph-single-node-bluestore.nix
index 8bd1a78244a2..e48cd3cce93f 100644
--- a/nixos/tests/ceph-single-node-bluestore.nix
+++ b/nixos/tests/ceph-single-node-bluestore.nix
@@ -109,6 +109,14 @@ let
     monA.wait_until_succeeds("ceph -s | grep 'quorum ${cfg.monA.name}'")
     monA.wait_until_succeeds("ceph -s | grep 'mgr: ${cfg.monA.name}(active,'")
 
+    # reduce memory usage in CI
+    monA.succeed(
+        # autotune has a minimum target of ~1Gi, manual cache management is required for lower values
+        "ceph config set osd bluestore_cache_autotune false",
+        # 16MiB should be enough for writing literally no data
+        "ceph config set osd bluestore_cache_size 16Mi",
+    )
+
     # Bootstrap OSDs
     monA.succeed(
         "mkdir -p /var/lib/ceph/osd/ceph-${cfg.osd0.name}",
