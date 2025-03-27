From: "PAEPCKE, Michael" <git@paepcke.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus-chrony-exporter: init at 0.12.0
Date: Thu, 27 Mar 2025 11:54:23 +0000
Message-ID: <393698.patch.902b0ec8fa02@nixpkgs.nixlore.dev>
In-Reply-To: <393698@nixpkgs.nixlore.dev>
References: <393698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393698/commits/902b0ec8fa024e427d0381d286e3f0efc5177411
X-GitHub-Login: paepckehh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pr/prometheus-chrony-exporter/package.nix | 36 +++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/pr/prometheus-chrony-exporter/package.nix

diff --git a/pkgs/by-name/pr/prometheus-chrony-exporter/package.nix b/pkgs/by-name/pr/prometheus-chrony-exporter/package.nix
new file mode 100644
index 000000000000..19340391e592
--- /dev/null
+++ b/pkgs/by-name/pr/prometheus-chrony-exporter/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "prometheus-chrony-exporter";
+  version = "0.12.0";
+
+  src = fetchFromGitHub {
+    owner = "superq";
+    repo = "chrony_exporter";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ZXqCZZx0UG8050SYgVwD+wnTX0N41Bjv1dhdQmOHmR4=";
+  };
+
+  vendorHash = "sha256-3zL7BrCdMVnt7F1FiZ2eQnKVhmCeW3aYKKX9v01ms/k=";
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    changelog = "https://github.com/superq/chrony_exporter/releases/tag/v${finalAttrs.version}";
+    homepage = "https://github.com/superq/chrony";
+    description = "Prometheus exporter for the chrony NTP service";
+    license = lib.licenses.asl20;
+    mainProgram = "chrony_exporter";
+    maintainers = with lib.maintainers; [ paepcke ];
+  };
+})
