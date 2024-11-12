From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] termscp: migrate to by-name
Date: Tue, 12 Nov 2024 20:05:23 +0000
Message-ID: <355503.patch.074882f46a3a@nixpkgs.nixlore.dev>
In-Reply-To: <355503@nixpkgs.nixlore.dev>
References: <355503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355503/commits/074882f46a3a479d3fc9b324e83eda3757d87635
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/termscp/package.nix       | 67 +++++++++++++++++++++++
 pkgs/tools/networking/termscp/default.nix | 67 -----------------------
 pkgs/top-level/all-packages.nix           |  2 -
 3 files changed, 67 insertions(+), 69 deletions(-)
 create mode 100644 pkgs/by-name/te/termscp/package.nix
 delete mode 100644 pkgs/tools/networking/termscp/default.nix

diff --git a/pkgs/by-name/te/termscp/package.nix b/pkgs/by-name/te/termscp/package.nix
new file mode 100644
index 000000000000..28c64ca348d0
--- /dev/null
+++ b/pkgs/by-name/te/termscp/package.nix
@@ -0,0 +1,67 @@
+{
+  lib,
+  dbus,
+  fetchFromGitHub,
+  openssl,
+  pkg-config,
+  rustPlatform,
+  samba,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "termscp";
+  version = "0.16.1";
+
+  src = fetchFromGitHub {
+    owner = "veeso";
+    repo = "termscp";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-tR+jfFdCSsf+WR8VUX60/mdfsp7cX9jUDI+CKIZkgEE=";
+  };
+
+  cargoHash = "sha256-g6A8rNOUduhdwSqunDlZvO7E07GmDgb1o2FVohFAcL0=";
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    dbus
+    openssl
+    samba
+  ];
+
+  # Needed to get openssl-sys to use pkg-config.
+  OPENSSL_NO_VENDOR = 1;
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  doInstallCheck = true;
+
+  checkFeatures = [ "isolated-tests" ];
+  checkFlags = [
+    # requires networking
+    "--skip=cli::remote::test::test_should_make_remote_args_from_one_bookmark_and_one_remote_with_local_dir"
+    "--skip=cli::remote::test::test_should_make_remote_args_from_two_bookmarks_and_local_dir"
+    "--skip=cli::remote::test::test_should_make_remote_args_from_two_remotes_and_local_dir"
+  ];
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    changelog = "https://github.com/veeso/termscp/blob/v${version}/CHANGELOG.md";
+    description = "Feature rich terminal UI file transfer and explorer with support for SCP/SFTP/FTP/S3/SMB";
+    homepage = "https://github.com/veeso/termscp";
+    license = lib.licenses.mit;
+    mainProgram = "termscp";
+    maintainers = with lib.maintainers; [
+      fab
+    ];
+    platforms = with lib.platforms; linux ++ darwin;
+  };
+}
diff --git a/pkgs/tools/networking/termscp/default.nix b/pkgs/tools/networking/termscp/default.nix
deleted file mode 100644
index 28c64ca348d0..000000000000
--- a/pkgs/tools/networking/termscp/default.nix
+++ /dev/null
@@ -1,67 +0,0 @@
-{
-  lib,
-  dbus,
-  fetchFromGitHub,
-  openssl,
-  pkg-config,
-  rustPlatform,
-  samba,
-  versionCheckHook,
-  nix-update-script,
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "termscp";
-  version = "0.16.1";
-
-  src = fetchFromGitHub {
-    owner = "veeso";
-    repo = "termscp";
-    rev = "refs/tags/v${version}";
-    hash = "sha256-tR+jfFdCSsf+WR8VUX60/mdfsp7cX9jUDI+CKIZkgEE=";
-  };
-
-  cargoHash = "sha256-g6A8rNOUduhdwSqunDlZvO7E07GmDgb1o2FVohFAcL0=";
-
-  nativeBuildInputs = [
-    pkg-config
-  ];
-
-  buildInputs = [
-    dbus
-    openssl
-    samba
-  ];
-
-  # Needed to get openssl-sys to use pkg-config.
-  OPENSSL_NO_VENDOR = 1;
-
-  nativeInstallCheckInputs = [
-    versionCheckHook
-  ];
-  doInstallCheck = true;
-
-  checkFeatures = [ "isolated-tests" ];
-  checkFlags = [
-    # requires networking
-    "--skip=cli::remote::test::test_should_make_remote_args_from_one_bookmark_and_one_remote_with_local_dir"
-    "--skip=cli::remote::test::test_should_make_remote_args_from_two_bookmarks_and_local_dir"
-    "--skip=cli::remote::test::test_should_make_remote_args_from_two_remotes_and_local_dir"
-  ];
-
-  passthru = {
-    updateScript = nix-update-script { };
-  };
-
-  meta = {
-    changelog = "https://github.com/veeso/termscp/blob/v${version}/CHANGELOG.md";
-    description = "Feature rich terminal UI file transfer and explorer with support for SCP/SFTP/FTP/S3/SMB";
-    homepage = "https://github.com/veeso/termscp";
-    license = lib.licenses.mit;
-    mainProgram = "termscp";
-    maintainers = with lib.maintainers; [
-      fab
-    ];
-    platforms = with lib.platforms; linux ++ darwin;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 57c48e063bb1..b814d2bd8f1d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5469,8 +5469,6 @@ with pkgs;
     pythonPackages = python3Packages;
   };
 
-  termscp = callPackage ../tools/networking/termscp { };
-
   texmacs = libsForQt5.callPackage ../applications/editors/texmacs {
     stdenv = if stdenv.hostPlatform.isDarwin then darwin.apple_sdk_11_0.stdenv else stdenv;
     extraFonts = true;
