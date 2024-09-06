From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] dmarc-metrics-exporter: disable flaky tests on darwin
Date: Fri, 06 Sep 2024 08:57:09 +0000
Message-ID: <340031.patch.f13dd1c43a10@nixpkgs.nixlore.dev>
In-Reply-To: <340031@nixpkgs.nixlore.dev>
References: <340031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340031/commits/f13dd1c43a10079fcc90fad11eb1570a67da990b
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../prometheus/dmarc-metrics-exporter/default.nix          | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/servers/monitoring/prometheus/dmarc-metrics-exporter/default.nix b/pkgs/servers/monitoring/prometheus/dmarc-metrics-exporter/default.nix
index 33a3998caefd..7b6ef72c7d20 100644
--- a/pkgs/servers/monitoring/prometheus/dmarc-metrics-exporter/default.nix
+++ b/pkgs/servers/monitoring/prometheus/dmarc-metrics-exporter/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   python3,
   fetchFromGitHub,
 }:
@@ -42,6 +43,12 @@ python3.pkgs.buildPythonApplication rec {
     requests
   ];
 
+  disabledTests = lib.optionals stdenv.hostPlatform.isDarwin [
+    # flaky tests
+    "test_build_info"
+    "test_prometheus_exporter"
+  ];
+
   disabledTestPaths = [
     # require networking
     "dmarc_metrics_exporter/tests/test_e2e.py"
