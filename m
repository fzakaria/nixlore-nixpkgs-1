From: "Johan Herland" <johan@herland.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus-slurm-exporter: init at 0.20
Date: Tue, 17 Jun 2025 09:11:46 +0000
Message-ID: <417482.patch.1b621248486f@nixpkgs.nixlore.dev>
In-Reply-To: <417482@nixpkgs.nixlore.dev>
References: <417482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417482/commits/1b621248486f652ac3e9c4d29cbe7fadb790399a
X-GitHub-Login: jherland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Acid Bong <acidbong@tilde.club>
---
 .../pr/prometheus-slurm-exporter/package.nix  | 30 +++++++++++++++++++
 1 file changed, 30 insertions(+)
 create mode 100644 pkgs/by-name/pr/prometheus-slurm-exporter/package.nix

diff --git a/pkgs/by-name/pr/prometheus-slurm-exporter/package.nix b/pkgs/by-name/pr/prometheus-slurm-exporter/package.nix
new file mode 100644
index 000000000000..a3c58246676b
--- /dev/null
+++ b/pkgs/by-name/pr/prometheus-slurm-exporter/package.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "prometheus-slurm-exporter";
+  version = "0.20";
+
+  src = fetchFromGitHub {
+    owner = "vpenso";
+    repo = "prometheus-slurm-exporter";
+    tag = finalAttrs.version;
+    hash = "sha256-KS9LoDuLQFq3KoKpHd8vg1jw20YCNRJNJrnBnu5vxvs=";
+  };
+
+  vendorHash = "sha256-A1dd9T9SIEHDCiVT2UwV6T02BSLh9ej6LC/2l54hgwI=";
+
+  # Needs a working slurm environment during test
+  doCheck = false;
+
+  meta = {
+    description = "Prometheus exporter for performance metrics from Slurm";
+    homepage = "https://github.com/vpenso/prometheus-slurm-exporter";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ jherland ];
+    mainProgram = "prometheus-slurm-exporter";
+  };
+})
