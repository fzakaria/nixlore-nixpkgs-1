From: "nartsisss" <nartsiss+git@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rustfinity: init at 0.2.13
Date: Fri, 29 Nov 2024 21:32:34 +0000
Message-ID: <360239.patch.4b5fd880b517@nixpkgs.nixlore.dev>
In-Reply-To: <360239@nixpkgs.nixlore.dev>
References: <360239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360239/commits/4b5fd880b517f5dd52143ce730d9f7ca3c24223d
X-GitHub-Login: nartsisss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rustfinity/package.nix | 41 ++++++++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/ru/rustfinity/package.nix

diff --git a/pkgs/by-name/ru/rustfinity/package.nix b/pkgs/by-name/ru/rustfinity/package.nix
new file mode 100644
index 000000000000..c3db2c136a21
--- /dev/null
+++ b/pkgs/by-name/ru/rustfinity/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchCrate,
+  pkg-config,
+  openssl,
+}:
+rustPlatform.buildRustPackage rec {
+  pname = "rustfinity";
+  version = "0.2.13";
+
+  src = fetchCrate {
+    inherit pname version;
+    hash = "sha256-yBWhY4Uta/K/Ka5DzhpZUiv0Y3Yfn4dI4ZARpJqTqY8=";
+  };
+
+  cargoHash = "sha256-jeV4R9UwKF5ZW2AZl/WZE2KTMGCzX4/dpP8uUIUD3CI=";
+
+  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [ pkg-config ];
+  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [ openssl ];
+
+  OPENSSL_NO_VENDOR = 1;
+
+  # Requires network and fs access
+  checkFlags = [
+    "--skip=challenge::tests::test_challenge_exists"
+    "--skip=crates_io::tests::test_get_latest_version"
+    "--skip=dir::tests::test_get_current_dir"
+    "--skip=download::tests::download_file::test_downloads_file"
+    "--skip=download::tests::download_file::test_renames_starter"
+  ];
+
+  meta = {
+    description = "CLI for Rustfinity challenges solving";
+    homepage = "https://github.com/dcodesdev/rustfinity.com/tree/main/crates/cli";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ nartsiss ];
+    mainProgram = "rustfinity";
+  };
+}
