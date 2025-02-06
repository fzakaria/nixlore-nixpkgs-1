From: "Niklas Korz" <niklas@niklaskorz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] cargo-lambda: move to pkgs/by-name
Date: Thu, 06 Feb 2025 17:29:28 +0000
Message-ID: <379874.patch.7565e40f8e10@nixpkgs.nixlore.dev>
In-Reply-To: <379874@nixpkgs.nixlore.dev>
References: <379874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379874/commits/7565e40f8e1022722d8d38686bfc8db5a9e57c96
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-lambda/package.nix      | 69 +++++++++++++++++++
 .../tools/rust/cargo-lambda/default.nix       | 69 -------------------
 pkgs/top-level/all-packages.nix               |  1 -
 3 files changed, 69 insertions(+), 70 deletions(-)
 create mode 100644 pkgs/by-name/ca/cargo-lambda/package.nix
 delete mode 100644 pkgs/development/tools/rust/cargo-lambda/default.nix

diff --git a/pkgs/by-name/ca/cargo-lambda/package.nix b/pkgs/by-name/ca/cargo-lambda/package.nix
new file mode 100644
index 000000000000..630e4dec1aa8
--- /dev/null
+++ b/pkgs/by-name/ca/cargo-lambda/package.nix
@@ -0,0 +1,69 @@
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
+  version = "1.6.3";
+
+  src = fetchFromGitHub {
+    owner = pname;
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-GiV5yjlzU4iU4BJ8Fq8I9uOchVCF2UGb+WLMMr7n8pc=";
+  };
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-JMYGcIli72pH5O8DXQb7++bvnIgBpyYykqRbddObaAI=";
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
+      matthiasbeyer
+    ];
+  };
+}
diff --git a/pkgs/development/tools/rust/cargo-lambda/default.nix b/pkgs/development/tools/rust/cargo-lambda/default.nix
deleted file mode 100644
index 630e4dec1aa8..000000000000
--- a/pkgs/development/tools/rust/cargo-lambda/default.nix
+++ /dev/null
@@ -1,69 +0,0 @@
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
-  version = "1.6.3";
-
-  src = fetchFromGitHub {
-    owner = pname;
-    repo = pname;
-    rev = "v${version}";
-    hash = "sha256-GiV5yjlzU4iU4BJ8Fq8I9uOchVCF2UGb+WLMMr7n8pc=";
-  };
-
-  useFetchCargoVendor = true;
-  cargoHash = "sha256-JMYGcIli72pH5O8DXQb7++bvnIgBpyYykqRbddObaAI=";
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
-      matthiasbeyer
-    ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e4cbe15d36b7..984fea1dc3e0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6666,7 +6666,6 @@ with pkgs;
   cargo-hf2 = callPackage ../development/tools/rust/cargo-hf2 {
     inherit (darwin.apple_sdk.frameworks) AppKit;
   };
-  cargo-lambda = callPackage ../development/tools/rust/cargo-lambda { };
   cargo-ndk = callPackage ../development/tools/rust/cargo-ndk {
     inherit (darwin.apple_sdk.frameworks) CoreGraphics Foundation;
   };
