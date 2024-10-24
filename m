From: "genga" <genga898@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] norisk-client: init at 0.5.16
Date: Thu, 24 Oct 2024 15:38:20 +0000
Message-ID: <350966.patch.88c6a3f68090@nixpkgs.nixlore.dev>
In-Reply-To: <350966@nixpkgs.nixlore.dev>
References: <350966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350966/commits/88c6a3f68090f8f64642d3ba7346b3492989f57b
X-GitHub-Login: genga898
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

noriskclient-launcher: update meta

norisk-client: update version and hashes

norisk-client: update to v0.5.16
---
 .../no/noriskclient-launcher/package.nix      | 74 +++++++++++++++++++
 1 file changed, 74 insertions(+)
 create mode 100644 pkgs/by-name/no/noriskclient-launcher/package.nix

diff --git a/pkgs/by-name/no/noriskclient-launcher/package.nix b/pkgs/by-name/no/noriskclient-launcher/package.nix
new file mode 100644
index 000000000000..77d3999cf4cd
--- /dev/null
+++ b/pkgs/by-name/no/noriskclient-launcher/package.nix
@@ -0,0 +1,74 @@
+{
+  lib,
+  fetchFromGitHub,
+
+  fetchNpmDeps,
+  npmHooks,
+  nodejs,
+
+  rustPlatform,
+  cargo-tauri_1,
+
+  pkg-config,
+  wrapGAppsHook3,
+
+  openssl,
+  libsoup_2_4,
+  webkitgtk_4_0,
+  glib-networking,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "noriskclient-launcher";
+  version = "0.5.16";
+
+  src = fetchFromGitHub {
+    owner = "NoRiskClient";
+    repo = "noriskclient-launcher";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-nM8yO7UYpSN8iC8DWbpUmrQHTERiqve2AwUt0w/bOTk=";
+  };
+
+  npmDeps = fetchNpmDeps {
+    name = "${pname}-${version}-npm-deps";
+    inherit src;
+    forceGitDeps = true;
+    hash = "sha256-tk/pZlub+rRDgEB51FA+MmXl6ihoFqBXGc8GaLP8Hu4=";
+  };
+
+  forceGitDeps = true;
+
+  makeCacheWritable = true;
+
+  cargoRoot = "src-tauri";
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-rm0s4GD+aSI9ilfY+8yrR1uuiNC1C9P7BnaEnCCTBQQ=";
+
+  buildAndTestSubdir = cargoRoot;
+
+  nativeBuildInputs = [
+    npmHooks.npmConfigHook
+    nodejs
+
+    cargo-tauri_1.hook
+
+    pkg-config
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    openssl
+    libsoup_2_4
+    webkitgtk_4_0
+    glib-networking
+  ];
+
+  meta = {
+    description = "Minecraft client application made using svelte + tauri";
+    homepage = "https://norisk.gg";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ genga898 ];
+    mainProgram = "no-risk-client";
+  };
+}
