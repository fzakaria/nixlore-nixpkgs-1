From: "Thibaut Smith" <thibaut.smith@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] oklch-color-picker: init at 2.2.1
Date: Sun, 22 Jun 2025 15:20:41 +0000
Message-ID: <419020.patch.18748c7d12b5@nixpkgs.nixlore.dev>
In-Reply-To: <419020@nixpkgs.nixlore.dev>
References: <419020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419020/commits/18748c7d12b512e97c05df45781c2edac9ed892c
X-GitHub-Login: Videl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/ok/oklch-color-picker/package.nix | 52 +++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/ok/oklch-color-picker/package.nix

diff --git a/pkgs/by-name/ok/oklch-color-picker/package.nix b/pkgs/by-name/ok/oklch-color-picker/package.nix
new file mode 100644
index 000000000000..03f574bf83c0
--- /dev/null
+++ b/pkgs/by-name/ok/oklch-color-picker/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  nix-update-script,
+  rustPlatform,
+  fetchFromGitHub,
+  versionCheckHook,
+  autoPatchelfHook,
+  wayland,
+  libxkbcommon,
+  libGL,
+  stdenv,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "oklch-color-picker";
+  version = "2.2.1";
+
+  src = fetchFromGitHub {
+    owner = "eero-lehtinen";
+    repo = "oklch-color-picker";
+    tag = "${finalAttrs.version}";
+    hash = "sha256-tPYxcZghGR1YZl1bwoDDIBmbTVGuksCpfgLYwG+k4Ws=";
+  };
+
+  cargoHash = "sha256-tdIkvBYKfcbCYXhDbIwXNNbNb4X32uBwDh3mAyqt/IM=";
+
+  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [ autoPatchelfHook ];
+
+  runtimeDependencies = [
+    wayland
+    libxkbcommon
+    libGL
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
+  doInstallCheck = true;
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Color picker for Oklch";
+    longDescription = ''
+      A standalone color picker application using the Oklch
+      colorspace (based on Oklab)
+    '';
+    homepage = "https://github.com/eero-lehtinen/oklch-color-picker";
+    changelog = "https://github.com/eero-lehtinen/oklch-color-picker/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ videl ];
+    broken = stdenv.hostPlatform.isDarwin;
+  };
+})
