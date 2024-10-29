From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/tests/k3s/etcd: add etcd health check
Date: Tue, 29 Oct 2024 20:25:04 +0000
Message-ID: <352182.patch.7011a66b4d49@nixpkgs.nixlore.dev>
In-Reply-To: <352182@nixpkgs.nixlore.dev>
References: <352182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352182/commits/7011a66b4d498f1e68788ba74948c8b5f36126bc
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/k3s/etcd.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/tests/k3s/etcd.nix b/nixos/tests/k3s/etcd.nix
index 2616ab02a609..7d9a7ba2b7d8 100644
--- a/nixos/tests/k3s/etcd.nix
+++ b/nixos/tests/k3s/etcd.nix
@@ -90,6 +90,9 @@ import ../make-test-python.nix (
       with subtest("should wait for etcdctl endpoint status to succeed"):
           etcd.wait_until_succeeds("etcdctl endpoint status")
 
+      with subtest("should wait for etcdctl endpoint health to succeed"):
+          etcd.wait_until_succeeds("etcdctl endpoint health")
+
       with subtest("should start k3s"):
           k3s.start()
           k3s.wait_for_unit("k3s")
