From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] alexandria: init at 0.12
Date: Wed, 02 Oct 2024 13:12:25 +0000
Message-ID: <345926.patch.975bf7a1f504@nixpkgs.nixlore.dev>
In-Reply-To: <345926@nixpkgs.nixlore.dev>
References: <345926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345926/commits/975bf7a1f5049eea9014f3d0e35b5aa024d9155f
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alexandria/package.nix | 80 ++++++++++++++++++++++++++
 1 file changed, 80 insertions(+)
 create mode 100644 pkgs/by-name/al/alexandria/package.nix

diff --git a/pkgs/by-name/al/alexandria/package.nix b/pkgs/by-name/al/alexandria/package.nix
new file mode 100644
index 000000000000..38039587ac55
--- /dev/null
+++ b/pkgs/by-name/al/alexandria/package.nix
@@ -0,0 +1,80 @@
+{
+  rustPlatform,
+  lib,
+  fetchFromGitHub,
+  libsoup,
+  pkg-config,
+  webkitgtk_4_0,
+  openssl,
+  nodejs,
+  npmHooks,
+  fetchNpmDeps,
+  gtk3,
+  wrapGAppsHook3,
+  cargo-tauri,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "alexandria";
+  version = "0.12";
+
+  src = fetchFromGitHub {
+    owner = "btpf";
+    repo = "Alexandria";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-NX89Sg639dSwUcUGrpgmdcO4tXl2iszctiRDcBVLbUA=";
+    fetchSubmodules = true;
+  };
+
+  prePatch = ''
+    chmod +w .. # make sure that /build/source is writeable
+  '';
+
+  npmDeps = fetchNpmDeps {
+    inherit src;
+    sourceRoot = "${src.name}";
+    hash = "sha256-/RGaZMCJftjzvFLp8J/d9+MsxQwe7P0WfISz0JE3fn4=";
+  };
+
+  cargoHash = "sha256-W8HCpGuDkq8XfdrSvYfAHyX+oh30/bX29qdclN4P5yo=";
+
+  env = {
+    OPENSSL_NO_VENDOR = 1;
+  };
+
+  nativeBuildInputs = [
+    cargo-tauri.hook
+    nodejs
+    npmHooks.npmConfigHook
+    pkg-config
+    rustPlatform.bindgenHook
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    openssl
+    webkitgtk_4_0
+    gtk3
+    libsoup
+  ];
+
+  npmRoot = "..";
+
+  sourceRoot = "${src.name}/src-tauri";
+
+  buildAndTestDir = ".";
+
+  meta = {
+    homepage = "https://github.com/btpf/Alexandria";
+    changelog = "https://github.com/btpf/Alexandria/releases/tag/v${version}";
+    description = "Minimalistic cross-platform eBook reader";
+    maintainers = with lib.maintainers; [ bot-wxt1221 ];
+    mainProgram = "alexandria";
+    platforms = [
+      "x86_64-linux"
+      "aarch64-darwin"
+      "x86_64-darwin"
+    ];
+    license = lib.licenses.gpl3Plus;
+  };
+}
