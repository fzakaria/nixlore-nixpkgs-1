From: "PAEPCKE, Michael" <git@paepcke.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus-opnsense-exporter: init at 0.0.10
Date: Sat, 28 Jun 2025 05:44:27 +0000
Message-ID: <420694.patch.c010dfee08e9@nixpkgs.nixlore.dev>
In-Reply-To: <420694@nixpkgs.nixlore.dev>
References: <420694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420694/commits/c010dfee08e9c89780270a89408e6bd46cae20a1
X-GitHub-Login: paepckehh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../prometheus-opnsense-exporter/package.nix  | 38 +++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/pr/prometheus-opnsense-exporter/package.nix

diff --git a/pkgs/by-name/pr/prometheus-opnsense-exporter/package.nix b/pkgs/by-name/pr/prometheus-opnsense-exporter/package.nix
new file mode 100644
index 000000000000..ddfa39745843
--- /dev/null
+++ b/pkgs/by-name/pr/prometheus-opnsense-exporter/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+buildGoModule (finalAttrs: {
+  pname = "prometheus-opnsense-exporter";
+  version = "0.0.10";
+
+  src = fetchFromGitHub {
+    owner = "athennamind";
+    repo = "opnsense-exporter";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-U/F301HkRfmzB8czwHP9u5UajR9CvxhSZwrJSIwcRd4=";
+  };
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X=github.com/prometheus/common/version.BuildDate=1970-01-01T00:00:00Z"
+    "-X github.com/prometheus/common/version.BuildUser=nix@nixpkgs"
+    "-X github.com/prometheus/common/version.Branch=master"
+    "-X github.com/prometheus/common/version.Revision=${finalAttrs.src.rev}"
+    "-X github.com/prometheus/common/version.Version=${finalAttrs.version}"
+  ];
+  vendorHash = null;
+  passthru.updateScript = nix-update-script { };
+  doInstallCheck = true;
+  meta = {
+    changelog = "https://github.com/AthennaMind/opnsense-exporter/releases/tag/v${finalAttrs.version}";
+    homepage = "https://githbub.com/AthennaMind/opnsense-exporter";
+    description = "Prometheus exporter for opnsense firewall appliances";
+    license = lib.licenses.mit;
+    mainProgram = "opnsense-exporter";
+    maintainers = with lib.maintainers; [ paepcke ];
+  };
+})
