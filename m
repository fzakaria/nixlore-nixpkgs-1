From: "Heitor Augusto" <IAm.HeitorALN@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cosmic-ext-calculator: init at 0.1.1
Date: Tue, 04 Feb 2025 20:38:13 +0000
Message-ID: <379412.patch.3451497d0e56@nixpkgs.nixlore.dev>
In-Reply-To: <379412@nixpkgs.nixlore.dev>
References: <379412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379412/commits/3451497d0e56cce3dc104e7f55bc83d111bd95a6
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../co/cosmic-ext-calculator/package.nix      | 57 +++++++++++++++++++
 1 file changed, 57 insertions(+)
 create mode 100644 pkgs/by-name/co/cosmic-ext-calculator/package.nix

diff --git a/pkgs/by-name/co/cosmic-ext-calculator/package.nix b/pkgs/by-name/co/cosmic-ext-calculator/package.nix
new file mode 100644
index 000000000000..e70dc26ff5d5
--- /dev/null
+++ b/pkgs/by-name/co/cosmic-ext-calculator/package.nix
@@ -0,0 +1,57 @@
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
+  nix-update-script,
+}:
+rustPlatform.buildRustPackage rec {
+  pname = "cosmic-ext-calculator";
+  version = "0.1.1";
+
+  src = fetchFromGitHub {
+    owner = "cosmic-utils";
+    repo = "calculator";
+    tag = version;
+    hash = "sha256-UO3JKPsztptNEFAxolRui9FxtCsTRgpXhHH242i9b6E=";
+  };
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-a4IOmCWKX8RR8xeKS6wdsTlNyTr91B93bYMDx/+/+04=";
+
+  nativeBuildInputs = [
+    libcosmicAppHook
+    just
+  ];
+
+  dontUseJustBuild = true;
+  dontUseJustCheck = true;
+
+  justFlags = [
+    "--set"
+    "prefix"
+    (placeholder "out")
+    "--set"
+    "bin-src"
+    "target/${stdenv.hostPlatform.rust.cargoShortTarget}/release/cosmic-ext-calculator"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    changelog = "https://github.com/cosmic-utils/calculator/releases/tag/${version}";
+    description = "Calculator for the COSMIC Desktop Environment";
+    homepage = "https://github.com/cosmic-utils/calculator";
+    license = lib.licenses.gpl3Only;
+    mainProgram = "cosmic-ext-calculator";
+    maintainers = with lib.maintainers; [ HeitorAugustoLN ];
+    platforms = lib.platforms.linux;
+    sourceProvenance = [ lib.sourceTypes.fromSource ];
+  };
+}
