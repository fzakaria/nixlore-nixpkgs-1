From: "Vladimir Pouzanov" <farcaller@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] prometheus-libvirt-exporter: init at 2.3.3
Date: Fri, 26 Jan 2024 11:50:38 +0000
Message-ID: <283985.patch.15dcbec89e67@nixpkgs.nixlore.dev>
In-Reply-To: <283985@nixpkgs.nixlore.dev>
References: <283985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283985/commits/15dcbec89e672c2142cc6ac2c0d5de25494370cc
X-GitHub-Login: farcaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../prometheus-libvirt-exporter/package.nix   | 39 +++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/pr/prometheus-libvirt-exporter/package.nix

diff --git a/pkgs/by-name/pr/prometheus-libvirt-exporter/package.nix b/pkgs/by-name/pr/prometheus-libvirt-exporter/package.nix
new file mode 100644
index 000000000000..762dd51cad70
--- /dev/null
+++ b/pkgs/by-name/pr/prometheus-libvirt-exporter/package.nix
@@ -0,0 +1,39 @@
+{ lib
+, buildGoModule
+, fetchFromGitHub
+, pkg-config
+, libvirt
+}:
+
+buildGoModule rec {
+  pname = "prometheus-libvirt-exporter";
+  version = "2.3.3";
+
+  src = fetchFromGitHub {
+    owner = "Tinkoff";
+    repo = "libvirt-exporter";
+    rev = "refs/tags/${version}";
+    hash = "sha256-loh7fgeF1/OuTt2MQSkl/7VnX25idoF57+HtzV9L/ns=";
+  };
+
+  vendorHash = null;
+
+  ldflags = [
+    "-X=main.Version=${version}"
+  ];
+
+  buildInputs = [
+    libvirt
+  ];
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  meta = with lib; {
+    description = "Prometheus metrics exporter for libvirt";
+    homepage = "https://github.com/Tinkoff/libvirt-exporter";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ farcaller ];
+  };
+}
