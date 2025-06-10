From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pve-tool: init at 0.1.2
Date: Tue, 10 Jun 2025 12:49:40 +0000
Message-ID: <415563.patch.37e52ed95ea1@nixpkgs.nixlore.dev>
In-Reply-To: <415563@nixpkgs.nixlore.dev>
References: <415563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415563/commits/37e52ed95ea1723391521c60edbd5b33fb49bf76
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pv/pve-tool/package.nix | 52 ++++++++++++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/pv/pve-tool/package.nix

diff --git a/pkgs/by-name/pv/pve-tool/package.nix b/pkgs/by-name/pv/pve-tool/package.nix
new file mode 100644
index 000000000000..2bbcc0fe3def
--- /dev/null
+++ b/pkgs/by-name/pv/pve-tool/package.nix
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
+  pname = "pve-tool";
+  version = "0.1.2";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "liberodark";
+    repo = "pve-tool";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-GorEZTTHUta5Q4OLVVhf8nsHwRXygcV4SL0fmUVlZIg=";
+  };
+
+  cargoHash = "sha256-OXwkrNTdsbZWLnbF5G91vwVX/vv1l1WUobRzA8Oen8Y=";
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
+  doInstallCheck = true;
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Lightweight tool for managing Proxmox VE snapshots across multiple nodes in a cluster";
+    homepage = "https://github.com/liberodark/pve-tool";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ liberodark ];
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+    mainProgram = "pve-tool";
+  };
+})
