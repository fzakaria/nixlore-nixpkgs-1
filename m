From: "Niklas Korz" <niklas@niklaskorz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 030/100] cargo-lambda: move to pkgs/by-name
Date: Thu, 13 Feb 2025 19:03:31 +0000
Message-ID: <381838.patch.a28531ff5719@nixpkgs.nixlore.dev>
In-Reply-To: <381838@nixpkgs.nixlore.dev>
References: <381838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381838/commits/a28531ff5719e478e1ec92b797a5b1d7ba146aeb
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7565e40f8e1022722d8d38686bfc8db5a9e57c96)
---
 pkgs/by-name/ca/cargo-lambda/package.nix      | 72 +++++++++++++++++++
 .../tools/rust/cargo-lambda/default.nix       | 72 -------------------
 pkgs/top-level/all-packages.nix               |  2 +-
 3 files changed, 73 insertions(+), 73 deletions(-)
 create mode 100644 pkgs/by-name/ca/cargo-lambda/package.nix
 delete mode 100644 pkgs/development/tools/rust/cargo-lambda/default.nix

diff --git a/pkgs/by-name/ca/cargo-lambda/package.nix b/pkgs/by-name/ca/cargo-lambda/package.nix
new file mode 100644
index 000000000000..1edf9989294b
--- /dev/null
+++ b/pkgs/by-name/ca/cargo-lambda/package.nix
@@ -0,0 +1,72 @@
+{
+  lib,
+  cacert,
+  curl,
+  rustPlatform,
+  fetchFromGitHub,
+  makeWrapper,
+  pkg-config,
+  openssl,
+  stdenv,
+  zig,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "cargo-lambda";
+  version = "1.5.0";
+
+  src = fetchFromGitHub {
+    owner = pname;
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-58kVtwBZEAlv9eVesqmWMZ+KxAwEiGMm8mCf9X5tPMI=";
+  };
+
+  cargoHash = "sha256-DoMIVpYtEHvYSW2THpZFdhoFI0zjC70hYnwnzGwkJ4Q=";
+
+  nativeCheckInputs = [ cacert ];
+
+  nativeBuildInputs = [
+    makeWrapper
+    pkg-config
+  ];
+
+  buildInputs =
+    [ openssl ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      curl
+    ];
+
+  checkFlags = [
+    # Tests disabled because they access the network.
+    "--skip=test_download_example"
+  ];
+
+  # Remove files that don't make builds reproducible:
+  # - Remove build.rs file that adds the build date to the version.
+  # - Remove cargo_lambda.rs that contains tests that reach the network.
+  postPatch = ''
+    rm crates/cargo-lambda-cli/build.rs
+    rm crates/cargo-lambda-cli/tests/cargo_lambda.rs
+  '';
+
+  postInstall = ''
+    wrapProgram $out/bin/cargo-lambda --prefix PATH : ${lib.makeBinPath [ zig ]}
+  '';
+
+  CARGO_LAMBDA_BUILD_INFO = "(nixpkgs)";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = with lib; {
+    description = "Cargo subcommand to help you work with AWS Lambda";
+    mainProgram = "cargo-lambda";
+    homepage = "https://cargo-lambda.info";
+    license = licenses.mit;
+    maintainers = with maintainers; [
+      taylor1791
+      calavera
+    ];
+  };
+}
diff --git a/pkgs/development/tools/rust/cargo-lambda/default.nix b/pkgs/development/tools/rust/cargo-lambda/default.nix
deleted file mode 100644
index 1edf9989294b..000000000000
--- a/pkgs/development/tools/rust/cargo-lambda/default.nix
+++ /dev/null
@@ -1,72 +0,0 @@
-{
-  lib,
-  cacert,
-  curl,
-  rustPlatform,
-  fetchFromGitHub,
-  makeWrapper,
-  pkg-config,
-  openssl,
-  stdenv,
-  zig,
-  nix-update-script,
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "cargo-lambda";
-  version = "1.5.0";
-
-  src = fetchFromGitHub {
-    owner = pname;
-    repo = pname;
-    rev = "v${version}";
-    hash = "sha256-58kVtwBZEAlv9eVesqmWMZ+KxAwEiGMm8mCf9X5tPMI=";
-  };
-
-  cargoHash = "sha256-DoMIVpYtEHvYSW2THpZFdhoFI0zjC70hYnwnzGwkJ4Q=";
-
-  nativeCheckInputs = [ cacert ];
-
-  nativeBuildInputs = [
-    makeWrapper
-    pkg-config
-  ];
-
-  buildInputs =
-    [ openssl ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      curl
-    ];
-
-  checkFlags = [
-    # Tests disabled because they access the network.
-    "--skip=test_download_example"
-  ];
-
-  # Remove files that don't make builds reproducible:
-  # - Remove build.rs file that adds the build date to the version.
-  # - Remove cargo_lambda.rs that contains tests that reach the network.
-  postPatch = ''
-    rm crates/cargo-lambda-cli/build.rs
-    rm crates/cargo-lambda-cli/tests/cargo_lambda.rs
-  '';
-
-  postInstall = ''
-    wrapProgram $out/bin/cargo-lambda --prefix PATH : ${lib.makeBinPath [ zig ]}
-  '';
-
-  CARGO_LAMBDA_BUILD_INFO = "(nixpkgs)";
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = with lib; {
-    description = "Cargo subcommand to help you work with AWS Lambda";
-    mainProgram = "cargo-lambda";
-    homepage = "https://cargo-lambda.info";
-    license = licenses.mit;
-    maintainers = with maintainers; [
-      taylor1791
-      calavera
-    ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d595d989b85d..052ab6380f0d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7010,7 +7010,7 @@ with pkgs;
   cargo-inspect = callPackage ../development/tools/rust/cargo-inspect {
     inherit (darwin.apple_sdk.frameworks) Security;
   };
-  cargo-lambda = callPackage ../development/tools/rust/cargo-lambda {
+  cargo-lambda = callPackage ../by-name/ca/cargo-lambda/package.nix {
     zig = buildPackages.zig_0_12;
   };
   cargo-msrv = callPackage ../development/tools/rust/cargo-msrv {
