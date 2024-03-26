From: "Sebastian Wendel" <swendel@srx.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] added prometheus exporter package for checking dnssec
Date: Tue, 26 Mar 2024 15:43:37 +0000
Message-ID: <299230.patch.2dcf1869ef39@nixpkgs.nixlore.dev>
In-Reply-To: <299230@nixpkgs.nixlore.dev>
References: <299230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299230/commits/2dcf1869ef39754ede9a0b5ea72ea25bb6352ebd
X-GitHub-Login: SebastianWendel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pr/prometheus-dnssec-exporter/package.nix | 24 +++++++++++++++++++
 1 file changed, 24 insertions(+)
 create mode 100644 pkgs/by-name/pr/prometheus-dnssec-exporter/package.nix

diff --git a/pkgs/by-name/pr/prometheus-dnssec-exporter/package.nix b/pkgs/by-name/pr/prometheus-dnssec-exporter/package.nix
new file mode 100644
index 000000000000..1f73e04b092c
--- /dev/null
+++ b/pkgs/by-name/pr/prometheus-dnssec-exporter/package.nix
@@ -0,0 +1,24 @@
+{ lib, buildGoModule, fetchFromGitHub, nixosTests }:
+
+buildGoModule rec {
+  pname = "prometheus-dnssec-exporter";
+  version = "b638685ed8d5919a88b45e85b3aec702f0fcc393";
+
+  src = fetchFromGitHub {
+    owner = "chrj";
+    repo = "prometheus-dnssec-exporter";
+    rev = version;
+    hash = "sha256-SGoQKSgTRfSyA65xEZ9P7Z956sLMhB88h3HaXmFywiQ=";
+  };
+
+  vendorHash = "sha256-u7X8v7h1aL8B1el4jFzGRKHvnaK+Rz0OCitaC6xgyjw=";
+
+  doCheck = false;
+
+  meta = with lib; {
+    inherit (src.meta) homepage;
+    description = "DNSSEC Exporter for Prometheus";
+    license = licenses.mit;
+    maintainers = with maintainers; [ SebastianWendel ];
+  };
+}
