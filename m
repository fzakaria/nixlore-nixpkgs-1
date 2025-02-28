From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hot-resize: init at 0.1.1
Date: Fri, 28 Feb 2025 22:53:30 +0000
Message-ID: <385927.patch.35040c84c8e2@nixpkgs.nixlore.dev>
In-Reply-To: <385927@nixpkgs.nixlore.dev>
References: <385927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385927/commits/35040c84c8e25acfe8c969f2701dd1ec9f62e465
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 861f591eb72db72469270e4699379de83931c768)
---
 pkgs/by-name/ho/hot-resize/package.nix | 79 ++++++++++++++++++++++++++
 1 file changed, 79 insertions(+)
 create mode 100644 pkgs/by-name/ho/hot-resize/package.nix

diff --git a/pkgs/by-name/ho/hot-resize/package.nix b/pkgs/by-name/ho/hot-resize/package.nix
new file mode 100644
index 000000000000..90338c4a89bf
--- /dev/null
+++ b/pkgs/by-name/ho/hot-resize/package.nix
@@ -0,0 +1,79 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  rustPlatform,
+  pkg-config,
+  makeWrapper,
+  udev,
+  systemd,
+  btrfs-progs,
+  cloud-utils,
+  cryptsetup,
+  e2fsprogs,
+  util-linux,
+  xfsprogs,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "hot-resize";
+  version = "0.1.1";
+
+  src = fetchFromGitHub {
+    owner = "liberodark";
+    repo = "hot-resize";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-uWPO+nUuA9REWLBLCOOO/T7QiSc5b5EPKH1N5N2KnC4=";
+  };
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-u+VW5aZkMhQ+dgRAHmK7avxp6PfzFyG49SfYr0stpuQ=";
+
+  nativeBuildInputs = [
+    pkg-config
+    makeWrapper
+  ];
+
+  buildInputs = [
+    udev
+    systemd.dev
+  ];
+
+  PKG_CONFIG_PATH = "${systemd.dev}/lib/pkgconfig";
+
+  postInstall = ''
+    wrapProgram $out/bin/hot-resize \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          btrfs-progs
+          cloud-utils
+          cryptsetup
+          e2fsprogs
+          udev
+          util-linux
+          xfsprogs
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
+    description = "Tool for hot resizing disk partitions and filesystems without rebooting";
+    homepage = "https://github.com/liberodark/hot-resize";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ liberodark ];
+    platforms = lib.platforms.linux;
+    mainProgram = "hot-resize";
+  };
+})
