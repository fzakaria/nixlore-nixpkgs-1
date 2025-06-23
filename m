From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] prometheus-tuya-smartplug-exporter: init at 1.0.4
Date: Mon, 23 Jun 2025 11:14:03 +0000
Message-ID: <419226.patch.ccb7f4dc1290@nixpkgs.nixlore.dev>
In-Reply-To: <419226@nixpkgs.nixlore.dev>
References: <419226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419226/commits/ccb7f4dc12902b376982ddf7ed0944a5be33a781
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../package.nix                               | 34 +++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/pr/prometheus-tuya-smartplug-exporter/package.nix

diff --git a/pkgs/by-name/pr/prometheus-tuya-smartplug-exporter/package.nix b/pkgs/by-name/pr/prometheus-tuya-smartplug-exporter/package.nix
new file mode 100644
index 000000000000..9dcbabfd9989
--- /dev/null
+++ b/pkgs/by-name/pr/prometheus-tuya-smartplug-exporter/package.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+let
+  version = "1.0.4";
+  src = fetchFromGitHub {
+    owner = "rkosegi";
+    repo = "tuya-smartplug-exporter";
+    rev = "v${version}";
+    hash = "sha256-6n14NLVV8jhg6a/WAR149px/nM0eKwgOIe5qBG8jbKA=";
+  };
+in
+buildGoModule {
+  pname = "prometheus-tuya-smartplug-exporter";
+  vendorHash = "sha256-ABIId1VSt3AgO4gHJakkmJrXClk0Q3dpY+DPLfmG3kw=";
+  inherit src version;
+
+  ldflags = [
+    "-X github.com/prometheus/common/version.Version=${version}"
+    "-X github.com/prometheus/common/version.Revision=${src.rev}"
+    "-X github.com/prometheus/common/version.Branch=unknown"
+  ];
+
+  meta = {
+    description = "Prometheus exporter for Tuya-based smartplug devices";
+    homepage = "https://github.com/rkosegi/tuya-smartplug-exporter";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ onny ];
+    mainProgram = "tuya-smartplug-exporter";
+  };
+}
