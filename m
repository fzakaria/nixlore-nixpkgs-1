From: "Curtis John" <admin@curtisrayjohn.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] feat(prometheus-omada-exporter): initial commit for prometheus-omada-exporter
Date: Wed, 07 Feb 2024 04:16:05 +0000
Message-ID: <286874.patch.6556c39a4df4@nixpkgs.nixlore.dev>
In-Reply-To: <286874@nixpkgs.nixlore.dev>
References: <286874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286874/commits/6556c39a4df48e53916447da7da8d775d06d626b
X-GitHub-Login: crutonjohn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is the initial commit to add support for charlie haley's prometheus omada exporter
---
 .../monitoring/prometheus/omada-exporter.nix  | 22 +++++++++++++++++++
 1 file changed, 22 insertions(+)
 create mode 100644 pkgs/servers/monitoring/prometheus/omada-exporter.nix

diff --git a/pkgs/servers/monitoring/prometheus/omada-exporter.nix b/pkgs/servers/monitoring/prometheus/omada-exporter.nix
new file mode 100644
index 000000000000..5efae16d19f9
--- /dev/null
+++ b/pkgs/servers/monitoring/prometheus/omada-exporter.nix
@@ -0,0 +1,22 @@
+{ lib, buildGoModule, fetchFromGitHub }:
+
+buildGoModule rec {
+  pname = "omada-exporter";
+  version = "v0.13.0";
+
+  src = fetchFromGitHub {
+    owner = "charlie-haley";
+    repo = "omada_exporter";
+    rev = version;
+    sha256 = "sha256-JedDF9uFUiYGwV6HATtbXDu08Ft0KRw08/sKSW+aqRo=";
+  };
+
+  vendorHash = "sha256-m4zc2/BVvhCuk+WWxBu283qF/kdeRZdYGv3N3zIslgU=";
+
+  meta = with lib; {
+    description = "Exporter for metrics from TP-Link Omada SDN Controller";
+    homepage = "https://github.com/charlie-haley/omada_exporter";
+    license = licenses.mit;
+    maintainers = with maintainers; [ crutonjohn ];
+  };
+}
