From: "Petr Hodina" <petr.hodina@luxonis.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mtk_uart: init at 0.1.1
Date: Sun, 30 Mar 2025 11:13:08 +0000
Message-ID: <394579.patch.aac0d53f8d36@nixpkgs.nixlore.dev>
In-Reply-To: <394579@nixpkgs.nixlore.dev>
References: <394579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394579/commits/aac0d53f8d36544d3eefce66ba54356cbce2b6ad
X-GitHub-Login: phodina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mt/mtk_uart/package.nix | 40 ++++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/mt/mtk_uart/package.nix

diff --git a/pkgs/by-name/mt/mtk_uart/package.nix b/pkgs/by-name/mt/mtk_uart/package.nix
new file mode 100644
index 000000000000..111af8f484ae
--- /dev/null
+++ b/pkgs/by-name/mt/mtk_uart/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  rustPlatform,
+  pkg-config,
+  libusb1,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "mtk_uartboot";
+  version = "0.1.1";
+
+  src = fetchFromGitHub {
+    owner = "981213";
+    repo = "mtk_uartboot";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-mwwm2TVBfOEqvQIP0Vl4Q2SkcZxX1JP7rShmjaY+pWE=";
+  };
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-DtYCSPcyLDYeo9fIQpHGdm5r6ijRAzsDExWcDuSvh/o=";
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    libusb1
+  ];
+
+  meta = {
+    description = "A tool for MediaTek UART boot mode";
+    homepage = "https://github.com/981213/mtk_uartboot";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ phodina ];
+    mainProgram = "mtk_uartboot";
+  };
+})
