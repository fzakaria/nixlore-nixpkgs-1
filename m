From: "Vinny Meller" <vinnymeller@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] quick-serve: init at 0.2.0
Date: Tue, 16 Apr 2024 19:52:23 +0000
Message-ID: <304618.patch.9abf7af52a35@nixpkgs.nixlore.dev>
In-Reply-To: <304618@nixpkgs.nixlore.dev>
References: <304618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304618/commits/9abf7af52a35beb759145de975f75397b37b5a67
X-GitHub-Login: vinnymeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qu/quick-serve/package.nix       | 101 ++++++++++++++++++
 .../qu/quick-serve/remove-e2e-test-path.patch |  11 ++
 2 files changed, 112 insertions(+)
 create mode 100644 pkgs/by-name/qu/quick-serve/package.nix
 create mode 100644 pkgs/by-name/qu/quick-serve/remove-e2e-test-path.patch

diff --git a/pkgs/by-name/qu/quick-serve/package.nix b/pkgs/by-name/qu/quick-serve/package.nix
new file mode 100644
index 000000000000..ccc9a85c8191
--- /dev/null
+++ b/pkgs/by-name/qu/quick-serve/package.nix
@@ -0,0 +1,101 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  makeBinaryWrapper,
+  copyDesktopItems,
+  makeDesktopItem,
+  libxkbcommon,
+  vulkan-loader,
+  zstd,
+  stdenv,
+  darwin,
+  wayland,
+  gtk3,
+  libGL,
+  wget,
+  tftp-hpa,
+}:
+rustPlatform.buildRustPackage rec {
+  pname = "quick-serve";
+  version = "0.2.0";
+
+  src = fetchFromGitHub {
+    owner = "joaofl";
+    repo = "quick-serve";
+    rev = "v${version}";
+    hash = "sha256-yO2D3w+aURLX8caFuadzRPdQDlI37ZB4CFzvO4J/zq8=";
+  };
+
+  cargoHash = "sha256-Cogt3eS97CM0Ym0k1C74NfIzNeC3ajIWdTsvwZtRL0U=";
+
+  patches = [ ./remove-e2e-test-path.patch ];
+
+  nativeBuildInputs = [
+    pkg-config
+    makeBinaryWrapper
+    copyDesktopItems
+  ];
+
+  nativeCheckInputs = [
+    wget
+    tftp-hpa
+  ];
+
+  buildInputs =
+    [
+      libxkbcommon
+      vulkan-loader
+      zstd
+      gtk3
+      libGL
+    ]
+    ++ lib.optionals stdenv.isDarwin (
+      with darwin.apple_sdk.frameworks;
+      [
+        CoreGraphics
+        Foundation
+        Metal
+        QuartzCore
+        Security
+      ]
+    )
+    ++ lib.optionals stdenv.isLinux [ wayland ];
+
+  runtimeDependencies = [
+    libxkbcommon
+    libGL
+  ] ++ lib.optionals stdenv.isLinux [ wayland ];
+
+  env = {
+    ZSTD_SYS_USE_PKG_CONFIG = true;
+  };
+
+  postInstall = ''
+    wrapProgram $out/bin/quick-serve \
+      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath runtimeDependencies}"
+  '';
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "Quick Serve";
+      exec = "quick-serve";
+      desktopName = "Quick Serve";
+      comment = "Standalone server for a prompt file serving";
+      categories = [
+        "Network"
+        "Utility"
+      ];
+    })
+  ];
+
+  meta = {
+    description = "Zero-config, multi-platform, multi-protocol standalone server for a prompt file serving";
+    homepage = "https://github.com/joaofl/quick-serve";
+    changelog = "https://github.com/joaofl/quick-serve/blob/${src.rev}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.vinnymeller ];
+    mainProgram = "quick-serve";
+  };
+}
diff --git a/pkgs/by-name/qu/quick-serve/remove-e2e-test-path.patch b/pkgs/by-name/qu/quick-serve/remove-e2e-test-path.patch
new file mode 100644
index 000000000000..7b1ffec97ec1
--- /dev/null
+++ b/pkgs/by-name/qu/quick-serve/remove-e2e-test-path.patch
@@ -0,0 +1,11 @@
+--- a/src/tests/common.rs
++++ b/src/tests/common.rs
+@@ -74,7 +74,6 @@ pub mod tests {
+             cmd.timeout(Duration::from_secs(3));
+             cmd.arg("-c");
+             cmd.arg(&dl_cmd);
+-            cmd.env("PATH", "/bin");
+             cmd.unwrap()
+         });
+
+
