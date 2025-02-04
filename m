From: "Heitor Augusto" <IAm.HeitorALN@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cosmic-ext-tweaks: init at 0.1.3
Date: Tue, 04 Feb 2025 21:18:48 +0000
Message-ID: <379419.patch.e86d97f2be50@nixpkgs.nixlore.dev>
In-Reply-To: <379419@nixpkgs.nixlore.dev>
References: <379419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379419/commits/e86d97f2be50ee6cdeff0d1ffccae6cb7ac8d17f
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cosmic-ext-tweaks/package.nix | 60 +++++++++++++++++++
 1 file changed, 60 insertions(+)
 create mode 100644 pkgs/by-name/co/cosmic-ext-tweaks/package.nix

diff --git a/pkgs/by-name/co/cosmic-ext-tweaks/package.nix b/pkgs/by-name/co/cosmic-ext-tweaks/package.nix
new file mode 100644
index 000000000000..f3ece6db260b
--- /dev/null
+++ b/pkgs/by-name/co/cosmic-ext-tweaks/package.nix
@@ -0,0 +1,60 @@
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
+  openssl,
+  nix-update-script,
+}:
+rustPlatform.buildRustPackage rec {
+  pname = "cosmic-ext-tweaks";
+  version = "0.1.3";
+
+  src = fetchFromGitHub {
+    owner = "cosmic-utils";
+    repo = "tweaks";
+    tag = version;
+    hash = "sha256-SzD2TnPrCKsG3d+t1695GSC+HCqK88wlO42saGAZLS8=";
+  };
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-LgrjrGusQ5HZJcAPsgV0hUgvcAZr8rlPyE3+z910+pI=";
+
+  nativeBuildInputs = [
+    libcosmicAppHook
+    just
+  ];
+
+  buildInputs = [ openssl ];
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
+    "target/${stdenv.hostPlatform.rust.cargoShortTarget}/release/cosmic-ext-tweaks"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    changelog = "https://github.com/cosmic-utils/tweaks/releases/tag/${version}";
+    description = "Tweaking tool for the COSMIC Desktop Environment";
+    homepage = "https://github.com/cosmic-utils/tweaks";
+    license = lib.licenses.gpl3Only;
+    mainProgram = "cosmic-ext-tweaks";
+    maintainers = with lib.maintainers; [ HeitorAugustoLN ];
+    platforms = lib.platforms.linux;
+    sourceProvenance = [ lib.sourceTypes.fromSource ];
+  };
+}
