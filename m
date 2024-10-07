From: "griffi-gh" <prasol258@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ttysvr: init at 0.3.3
Date: Mon, 07 Oct 2024 20:27:43 +0000
Message-ID: <347166.patch.fdd3f0bd8d3c@nixpkgs.nixlore.dev>
In-Reply-To: <347166@nixpkgs.nixlore.dev>
References: <347166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347166/commits/fdd3f0bd8d3c5e511376c3cc75f256ef6b9853f2
X-GitHub-Login: griffi-gh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tt/ttysvr/package.nix | 72 ++++++++++++++++++++++++++++++
 1 file changed, 72 insertions(+)
 create mode 100644 pkgs/by-name/tt/ttysvr/package.nix

diff --git a/pkgs/by-name/tt/ttysvr/package.nix b/pkgs/by-name/tt/ttysvr/package.nix
new file mode 100644
index 000000000000..a4537246c025
--- /dev/null
+++ b/pkgs/by-name/tt/ttysvr/package.nix
@@ -0,0 +1,72 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  versionCheckHook,
+  nix-update-script,
+  # Runtime deps:
+  alsa-lib,
+  udev,
+  libGL,
+  vulkan-headers,
+  vulkan-loader,
+}:
+rustPlatform.buildRustPackage rec {
+  pname = "ttysvr";
+  version = "0.3.3";
+
+  src = fetchFromGitHub {
+    owner = "cxreiff";
+    repo = "ttysvr";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-qUwnx+hwd3PRzz1TlQzPAppj6aTZZpTG2e5cBaA3zZI=";
+  };
+  cargoHash = "sha256-kIE8+FUS3i8Ulkj35lO1iRmFx5x+r89THVuzNzAv6tE=";
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    alsa-lib
+    udev
+    libGL
+    vulkan-headers
+    vulkan-loader
+  ];
+
+  postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
+    patchelf $out/bin/ttysvr \
+      --add-rpath ${
+        lib.makeLibraryPath [
+          libGL
+          vulkan-loader
+        ]
+      }
+  '';
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  versionCheckProgramArg = [ "--version" ];
+  doInstallCheck = true;
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Screen saver for your terminal";
+    homepage = "https://github.com/cxreiff/ttysvr";
+    changelog = "https://github.com/cxreiff/ttysvr/releases/tag/v${version}";
+    license = with lib.licenses; [
+      asl20
+      mit
+    ];
+    maintainers = with lib.maintainers; [ griffi-gh ];
+    mainProgram = "ttysvr";
+    platforms = with lib.platforms; linux;
+  };
+}
