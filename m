From: "Heitor Augusto" <IAm.HeitorALN@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cosmic-ext-applet-emoji-selector: init at 0.1.5-unstable-2025-06-12
Date: Sat, 21 Jun 2025 22:08:08 +0000
Message-ID: <418854.patch.312876f38c1c@nixpkgs.nixlore.dev>
In-Reply-To: <418854@nixpkgs.nixlore.dev>
References: <418854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418854/commits/312876f38c1cafd1808c0909a3e4b21cce892113
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../package.nix                               | 72 +++++++++++++++++++
 1 file changed, 72 insertions(+)
 create mode 100644 pkgs/by-name/co/cosmic-ext-applet-emoji-selector/package.nix

diff --git a/pkgs/by-name/co/cosmic-ext-applet-emoji-selector/package.nix b/pkgs/by-name/co/cosmic-ext-applet-emoji-selector/package.nix
new file mode 100644
index 000000000000..814b5a9f38d3
--- /dev/null
+++ b/pkgs/by-name/co/cosmic-ext-applet-emoji-selector/package.nix
@@ -0,0 +1,72 @@
+# SPDX-License-Identifier: MIT
+# SPDX-FileCopyrightText: Lily Foster <lily@lily.flowers>
+# Portions of this code are adapted from nixos-cosmic
+# https://github.com/lilyinstarlight/nixos-cosmic
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  libcosmicAppHook,
+  just,
+  util-linux,
+  nix-update-script,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "cosmic-ext-applet-emoji-selector";
+  version = "0.1.5-unstable-2025-06-12";
+
+  src = fetchFromGitHub {
+    owner = "bGVia3VjaGVu";
+    repo = "cosmic-ext-applet-emoji-selector";
+    rev = "f7333f23b235121b2c85787f82d94bf8804c6b50";
+    hash = "sha256-BDI5tV6Gzbwtm6Vex46CYDpTqMupssOJUZU0YNGyIqM=";
+  };
+
+  cargoHash = "sha256-uEcxVaLCXVxSCkKPUgTom86ropE3iXiPyy6ITufWa5k=";
+
+  nativeBuildInputs = [
+    just
+    libcosmicAppHook
+    util-linux
+  ];
+
+  dontUseJustBuild = true;
+  dontUseJustCheck = true;
+
+  justFlags = [
+    "--set"
+    "prefix"
+    (placeholder "out")
+  ];
+
+  installTargets = [
+    "install"
+    "install-schema"
+  ];
+
+  postPatch = ''
+    substituteInPlace justfile \
+      --replace-fail './target/release' './target/${stdenv.hostPlatform.rust.cargoShortTarget}/release' \
+      --replace-fail '~/.config/cosmic' "$out/share/cosmic"
+  '';
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version"
+      "branch=HEAD"
+    ];
+  };
+
+  meta = {
+    description = "Emoji selector applet for the COSMIC Desktop Environment";
+    homepage = "https://github.com/leb-kuchen/cosmic-ext-applet-emoji-selector";
+    license = with lib.licenses; [
+      mit
+      mpl20
+    ];
+    mainProgram = "cosmic-ext-applet-emoji-selector";
+    maintainers = with lib.maintainers; [ HeitorAugustoLN ];
+    platforms = lib.platforms.linux;
+  };
+})
