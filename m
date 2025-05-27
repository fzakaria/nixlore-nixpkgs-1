From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nvme-rs: init at 0.1.0
Date: Tue, 27 May 2025 21:22:31 +0000
Message-ID: <411541.patch.528e46c803a1@nixpkgs.nixlore.dev>
In-Reply-To: <411541@nixpkgs.nixlore.dev>
References: <411541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411541/commits/528e46c803a13414e026625cbd5e98da9fa3636e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 963babe8514638c8e97b1f304d434d377caef7ce)
---
 pkgs/by-name/nv/nvme-rs/package.nix | 52 +++++++++++++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/nv/nvme-rs/package.nix

diff --git a/pkgs/by-name/nv/nvme-rs/package.nix b/pkgs/by-name/nv/nvme-rs/package.nix
new file mode 100644
index 000000000000..3620fe08c45d
--- /dev/null
+++ b/pkgs/by-name/nv/nvme-rs/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  rustPlatform,
+  pkg-config,
+  openssl,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "nvme-rs";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "liberodark";
+    repo = "nvme-rs";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-yM0jzqO+BpsIcr+IMZf5idAY4DTpLxP1VGISzhWhOlI=";
+  };
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-V9drHGeY0dvMVdCd016kELGZe7r/Qhia8fGRI9CO/ns=";
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    openssl
+  ];
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  versionCheckProgramArg = "--version";
+  doInstallCheck = true;
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Lightweight tool for monitoring NVMe drive health with email alerts";
+    homepage = "https://github.com/liberodark/nvme-rs";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ liberodark ];
+    platforms = lib.platforms.linux;
+    mainProgram = "nvme-rs";
+  };
+})
