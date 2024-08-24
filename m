From: "Bruno Bigras" <bigras.bruno@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus-nats-exporter: add updateScript and testVersion
Date: Sat, 24 Aug 2024 05:04:18 +0000
Message-ID: <336946.patch.437d92c6ade8@nixpkgs.nixlore.dev>
In-Reply-To: <336946@nixpkgs.nixlore.dev>
References: <336946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336946/commits/437d92c6ade842199fb2befd476fa7d966b0a04a
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../monitoring/prometheus/nats-exporter.nix     | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/monitoring/prometheus/nats-exporter.nix b/pkgs/servers/monitoring/prometheus/nats-exporter.nix
index fc8d360fc97a..3bad1d97ac44 100644
--- a/pkgs/servers/monitoring/prometheus/nats-exporter.nix
+++ b/pkgs/servers/monitoring/prometheus/nats-exporter.nix
@@ -1,4 +1,4 @@
-{ lib, buildGoModule, fetchFromGitHub }:
+{ lib, buildGoModule, fetchFromGitHub, gitUpdater, testers, prometheus-nats-exporter }:
 
 buildGoModule rec {
   pname = "prometheus-nats-exporter";
@@ -18,6 +18,21 @@ buildGoModule rec {
     export GODEBUG=x509sha1=1;
   '';
 
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.version=${version}"
+  ];
+
+  passthru = {
+    updateScript = gitUpdater { rev-prefix = "v"; };
+    tests = {
+      prometheus-nats-exporter-version = testers.testVersion {
+        package = prometheus-nats-exporter;
+      };
+    };
+  };
+
   meta = with lib; {
     description = "Exporter for NATS metrics";
     homepage = "https://github.com/nats-io/prometheus-nats-exporter";
