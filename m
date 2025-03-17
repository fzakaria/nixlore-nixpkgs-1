From: "PAEPCKE, Michael" <git@paepcke.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go-ecoflow-exporter: init at 0.1.4
Date: Mon, 17 Mar 2025 07:37:45 +0000
Message-ID: <390594.patch.10c2c3967e68@nixpkgs.nixlore.dev>
In-Reply-To: <390594@nixpkgs.nixlore.dev>
References: <390594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390594/commits/10c2c3967e68e9d461eebcb13c411e58210e9f5c
X-GitHub-Login: paepckehh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../go/go-ecoflow-exporter/package.nix        | 36 +++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/go/go-ecoflow-exporter/package.nix

diff --git a/pkgs/by-name/go/go-ecoflow-exporter/package.nix b/pkgs/by-name/go/go-ecoflow-exporter/package.nix
new file mode 100644
index 000000000000..79a36efa67b1
--- /dev/null
+++ b/pkgs/by-name/go/go-ecoflow-exporter/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "go-ecoflow-exporter";
+  version = "1.4.0";
+
+  src = fetchFromGitHub {
+    owner = "tess1o";
+    repo = "go-ecoflow-exporter";
+    tag = "${finalAttrs.version}";
+    hash = "sha256-VCzMItYgnuDXDYdrk/ojzqUE2Fjr7KWGNnLhoQ+ZPYs=";
+  };
+
+  vendorHash = "sha256-UbV6V06zxXMTd0v+rDPGoMFn9X5mMCiX41g49IGnoT8=";
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    changelog = "https://github.com/tess1o/go-ecoflow-exporter/releases/tag/${finalAttrs.version}";
+    homepage = "https://github.com/tess1o/go-ecoflow-exporter";
+    description = "Ecoflow solar battery mqtt timescale, redis, prometheus metrics exporter";
+    license = lib.licenses.mit;
+    mainProgram = "go-ecoflow-exporter";
+    maintainers = with lib.maintainers; [ paepcke ];
+  };
+})
