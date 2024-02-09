From: "Curtis John" <admin@curtisrayjohn.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] feat(prometheus-omada-exporter): init at v0.13.0
Date: Fri, 09 Feb 2024 17:33:13 +0000
Message-ID: <287533.patch.edb3e2cff339@nixpkgs.nixlore.dev>
In-Reply-To: <287533@nixpkgs.nixlore.dev>
References: <287533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287533/commits/edb3e2cff3391fcd3ee7919a5a4cb144af47cde9
X-GitHub-Login: crutonjohn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

initial commit of the prometheus-omada-exporter
---
 .../pr/prometheus-omada-exporter/package.nix  | 22 +++++++++++++++++++
 1 file changed, 22 insertions(+)
 create mode 100644 pkgs/by-name/pr/prometheus-omada-exporter/package.nix

diff --git a/pkgs/by-name/pr/prometheus-omada-exporter/package.nix b/pkgs/by-name/pr/prometheus-omada-exporter/package.nix
new file mode 100644
index 000000000000..5efae16d19f9
--- /dev/null
+++ b/pkgs/by-name/pr/prometheus-omada-exporter/package.nix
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
