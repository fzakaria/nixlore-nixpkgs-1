From: =?utf-8?q?Christian_K=C3=B6gler?= <ck3d@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus-nvidia-gpu-exporter: initial version 1.2.1
Date: Wed, 01 May 2024 10:20:10 +0000
Message-ID: <308231.patch.51e21c8bca77@nixpkgs.nixlore.dev>
In-Reply-To: <308231@nixpkgs.nixlore.dev>
References: <308231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308231/commits/51e21c8bca77fcd1763cca5d8a0fb2bf37ae47ea
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../package.nix                               | 37 +++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/pr/prometheus-nvidia-gpu-exporter/package.nix

diff --git a/pkgs/by-name/pr/prometheus-nvidia-gpu-exporter/package.nix b/pkgs/by-name/pr/prometheus-nvidia-gpu-exporter/package.nix
new file mode 100644
index 000000000000..2e105b519f6b
--- /dev/null
+++ b/pkgs/by-name/pr/prometheus-nvidia-gpu-exporter/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule rec {
+  pname = "prometheus-nvidia-gpu-exporter";
+  version = "1.2.1";
+
+  src = fetchFromGitHub {
+    owner = "utkuozdemir";
+    repo = "nvidia_gpu_exporter";
+    rev = "v${version}";
+    hash = "sha256-+YmZ25OhOeIulkOH/Apqh3jGQ4Vanv0GIuc/EjBiZ+w=";
+  };
+
+  vendorHash = "sha256-Dsp98EWRiRaawYmdr3KR2YTteeD9cmHUHQoq5CnH9gA=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X=github.com/prometheus/common/version.Version=${version}"
+    "-X=github.com/prometheus/common/version.Revision=${src.rev}"
+    "-X=github.com/prometheus/common/version.Branch=${src.rev}"
+    "-X=github.com/prometheus/common/version.BuildUser=goreleaser"
+    "-X=github.com/prometheus/common/version.BuildDate=1970-01-01T00:00:00Z"
+  ];
+
+  meta = {
+    description = "Nvidia GPU exporter for prometheus using nvidia-smi binary";
+    homepage = "https://github.com/utkuozdemir/nvidia_gpu_exporter";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ck3d ];
+    mainProgram = "nvidia_gpu_exporter";
+  };
+}
