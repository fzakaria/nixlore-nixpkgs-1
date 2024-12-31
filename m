From: "Otavio Salvador" <otavio@ossystems.com.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cargo-msrv: move to pkgs/by-name
Date: Tue, 31 Dec 2024 18:54:25 +0000
Message-ID: <369746.patch.1d12e6144db0@nixpkgs.nixlore.dev>
In-Reply-To: <369746@nixpkgs.nixlore.dev>
References: <369746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369746/commits/1d12e6144db0a34c452c6ebc68a13adfc6f09fbd
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Otavio Salvador <otavio@ossystems.com.br>
---
 pkgs/by-name/ca/cargo-msrv/package.nix        | 61 ++++++++++++++++
 .../tools/rust/cargo-msrv/default.nix         | 70 -------------------
 pkgs/top-level/all-packages.nix               |  3 -
 3 files changed, 61 insertions(+), 73 deletions(-)
 create mode 100644 pkgs/by-name/ca/cargo-msrv/package.nix
 delete mode 100644 pkgs/development/tools/rust/cargo-msrv/default.nix

diff --git a/pkgs/by-name/ca/cargo-msrv/package.nix b/pkgs/by-name/ca/cargo-msrv/package.nix
new file mode 100644
index 000000000000..4ce70db69e9c
--- /dev/null
+++ b/pkgs/by-name/ca/cargo-msrv/package.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  rustup,
+  openssl,
+  stdenv,
+  makeWrapper,
+  gitUpdater,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "cargo-msrv";
+  version = "0.16.2";
+
+  src = fetchFromGitHub {
+    owner = "foresterre";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-pgSwyq5KK9PCsmMnquufaw2oW7VSm93xRmozi/uqzNc=";
+  };
+
+  cargoHash = "sha256-4eGoNKv76+3QVRUbTPiqTiLbQoOX6mVouJ3puxN6pMY=";
+
+  passthru = {
+    updateScript = gitUpdater {
+      rev-prefix = "v";
+      ignoredVersions = ".(rc|beta).*";
+    };
+  };
+
+  # Integration tests fail
+  doCheck = false;
+
+  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [ openssl ];
+
+  nativeBuildInputs = [
+    pkg-config
+    makeWrapper
+  ];
+
+  # Depends at run-time on having rustup in PATH
+  postInstall = ''
+    wrapProgram $out/bin/cargo-msrv --prefix PATH : ${lib.makeBinPath [ rustup ]};
+  '';
+
+  meta = with lib; {
+    description = "Cargo subcommand \"msrv\": assists with finding your minimum supported Rust version (MSRV)";
+    mainProgram = "cargo-msrv";
+    homepage = "https://github.com/foresterre/cargo-msrv";
+    license = with licenses; [
+      asl20 # or
+      mit
+    ];
+    maintainers = with maintainers; [
+      otavio
+      matthiasbeyer
+    ];
+  };
+}
diff --git a/pkgs/development/tools/rust/cargo-msrv/default.nix b/pkgs/development/tools/rust/cargo-msrv/default.nix
deleted file mode 100644
index 4a1ff0908d59..000000000000
--- a/pkgs/development/tools/rust/cargo-msrv/default.nix
+++ /dev/null
@@ -1,70 +0,0 @@
-{
-  lib,
-  rustPlatform,
-  fetchFromGitHub,
-  pkg-config,
-  rustup,
-  openssl,
-  stdenv,
-  libiconv,
-  Security,
-  makeWrapper,
-  gitUpdater,
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "cargo-msrv";
-  version = "0.16.2";
-
-  src = fetchFromGitHub {
-    owner = "foresterre";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "sha256-pgSwyq5KK9PCsmMnquufaw2oW7VSm93xRmozi/uqzNc=";
-  };
-
-  cargoHash = "sha256-4eGoNKv76+3QVRUbTPiqTiLbQoOX6mVouJ3puxN6pMY=";
-
-  passthru = {
-    updateScript = gitUpdater {
-      rev-prefix = "v";
-      ignoredVersions = ".(rc|beta).*";
-    };
-  };
-
-  # Integration tests fail
-  doCheck = false;
-
-  buildInputs =
-    if stdenv.hostPlatform.isDarwin then
-      [
-        libiconv
-        Security
-      ]
-    else
-      [ openssl ];
-
-  nativeBuildInputs = [
-    pkg-config
-    makeWrapper
-  ];
-
-  # Depends at run-time on having rustup in PATH
-  postInstall = ''
-    wrapProgram $out/bin/cargo-msrv --prefix PATH : ${lib.makeBinPath [ rustup ]};
-  '';
-
-  meta = with lib; {
-    description = "Cargo subcommand \"msrv\": assists with finding your minimum supported Rust version (MSRV)";
-    mainProgram = "cargo-msrv";
-    homepage = "https://github.com/foresterre/cargo-msrv";
-    license = with licenses; [
-      asl20 # or
-      mit
-    ];
-    maintainers = with maintainers; [
-      otavio
-      matthiasbeyer
-    ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 679e0a50c3a8..c8f55bed9b85 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6820,9 +6820,6 @@ with pkgs;
     zig = buildPackages.zig_0_12;
     inherit (darwin.apple_sdk.frameworks) CoreServices Security;
   };
-  cargo-msrv = callPackage ../development/tools/rust/cargo-msrv {
-    inherit (darwin.apple_sdk.frameworks) Security;
-  };
   cargo-ndk = callPackage ../development/tools/rust/cargo-ndk {
     inherit (darwin.apple_sdk.frameworks) CoreGraphics Foundation;
   };
