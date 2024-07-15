From: "Michael 'ASAP' Weinrich" <michael@a5ap.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/19] nixos/tests: added certificates test
Date: Mon, 15 Jul 2024 22:26:45 +0000
Message-ID: <327498.patch.54e260c34603@nixpkgs.nixlore.dev>
In-Reply-To: <327498@nixpkgs.nixlore.dev>
References: <327498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327498/commits/54e260c346037aaadda563dec05516bb08e1316a
X-GitHub-Login: MadnessASAP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 29eb36ab1f28..36a64f378506 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -187,6 +187,7 @@ in {
   ceph-multi-node = handleTestOn [ "aarch64-linux" "x86_64-linux" ] ./ceph-multi-node.nix {};
   ceph-single-node = handleTestOn [ "aarch64-linux" "x86_64-linux" ] ./ceph-single-node.nix {};
   ceph-single-node-bluestore = handleTestOn [ "aarch64-linux" "x86_64-linux" ] ./ceph-single-node-bluestore.nix {};
+  certificates = import ./certificates { inherit runTest; };
   certmgr = handleTest ./certmgr.nix {};
   cfssl = handleTestOn ["aarch64-linux" "x86_64-linux"] ./cfssl.nix {};
   cgit = handleTest ./cgit.nix {};
