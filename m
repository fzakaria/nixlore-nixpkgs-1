From: "PAEPCKE, Michael" <git@paepcke.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus-chrony-exporter: init at 0.12.0
Date: Thu, 27 Mar 2025 10:45:12 +0000
Message-ID: <393681.patch.79d4553a8059@nixpkgs.nixlore.dev>
In-Reply-To: <393681@nixpkgs.nixlore.dev>
References: <393681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393681/commits/79d4553a8059897291d11bbd54dcbbc005052221
X-GitHub-Login: paepckehh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pr/prometheus-chrony-exporter/package.nix | 35 +++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/pr/prometheus-chrony-exporter/package.nix

diff --git a/pkgs/by-name/pr/prometheus-chrony-exporter/package.nix b/pkgs/by-name/pr/prometheus-chrony-exporter/package.nix
new file mode 100644
index 000000000000..f363ba8de742
--- /dev/null
+++ b/pkgs/by-name/pr/prometheus-chrony-exporter/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+buildGoModule rec {
+  pname = "prometheus-chrony-exporter";
+  version = "0.12.0";
+
+  src = fetchFromGitHub {
+    owner = "superq";
+    repo = "chrony_exporter";
+    tag = "v${version}";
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
+  passthru.updateScript = nix-update-script {};
+
+  meta = {
+    changelog = "https://github.com/superq/chrony_exporter/releases/tag/v${version}";
+    homepage = "https://github.com/superq/chrony";
+    description = "Prometheus exporter for the chrony NTP service";
+    license = lib.licenses.asl20;
+    mainProgram = "chrony_exporter";
+    maintainers = with lib.maintainers; [paepcke];
+  };
+}
