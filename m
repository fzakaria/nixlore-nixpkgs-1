From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.prometheus-exporters.dnsmasq: wait for DNSMasq before testing the exporter
Date: Sun, 18 Feb 2024 21:27:13 +0000
Message-ID: <289847.patch.471efa2c8458@nixpkgs.nixlore.dev>
In-Reply-To: <289847@nixpkgs.nixlore.dev>
References: <289847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289847/commits/471efa2c84584e69615127f0428ce4e298bab599
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When DNSMasq is not yet completly started trying to call the exporter
fails.

(cherry picked from commit 21a671c1acd2225c3d4defcdd6298d83b6b89b40)
---
 nixos/tests/prometheus-exporters.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/tests/prometheus-exporters.nix b/nixos/tests/prometheus-exporters.nix
index e9f54208e95f..c7d4b6e778e9 100644
--- a/nixos/tests/prometheus-exporters.nix
+++ b/nixos/tests/prometheus-exporters.nix
@@ -218,6 +218,9 @@ let
         services.dnsmasq.enable = true;
       };
       exporterTest = ''
+        wait_for_unit("dnsmasq.service")
+        wait_for_open_port(53)
+        wait_for_file("/var/lib/dnsmasq/dnsmasq.leases")
         wait_for_unit("prometheus-dnsmasq-exporter.service")
         wait_for_open_port(9153)
         succeed("curl -sSf http://localhost:9153/metrics | grep 'dnsmasq_leases 0'")
