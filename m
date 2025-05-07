From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cargo-flamegraph: Move to by-name
Date: Wed, 07 May 2025 05:55:52 +0000
Message-ID: <404842.patch.180e1c3570dc@nixpkgs.nixlore.dev>
In-Reply-To: <404842@nixpkgs.nixlore.dev>
References: <404842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404842/commits/180e1c3570dc9b29ad33427126151f17cec2b99e
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 pkgs/by-name/ca/cargo-flamegraph/package.nix  | 48 +++++++++++++++++++
 .../tools/rust/cargo-flamegraph/default.nix   | 48 -------------------
 pkgs/top-level/all-packages.nix               |  2 +-
 3 files changed, 49 insertions(+), 49 deletions(-)
 create mode 100644 pkgs/by-name/ca/cargo-flamegraph/package.nix
 delete mode 100644 pkgs/development/tools/rust/cargo-flamegraph/default.nix

diff --git a/pkgs/by-name/ca/cargo-flamegraph/package.nix b/pkgs/by-name/ca/cargo-flamegraph/package.nix
new file mode 100644
index 000000000000..63c8b27b195e
--- /dev/null
+++ b/pkgs/by-name/ca/cargo-flamegraph/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  rustPlatform,
+  makeWrapper,
+  perf,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "cargo-flamegraph";
+  version = "0.6.8";
+
+  src = fetchFromGitHub {
+    owner = "flamegraph-rs";
+    repo = "flamegraph";
+    rev = "v${version}";
+    sha256 = "sha256-JGUABNCZhDyTTrjFCRsT+wkuAeZn9mCHCI6XgGYEl7Y=";
+  };
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-FjLjEoorbZC2WZ424w2aFLmd4dIfy5s13sR8BSRVNIo=";
+
+  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [ makeWrapper ];
+
+  postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
+    wrapProgram $out/bin/cargo-flamegraph \
+      --set-default PERF ${perf}/bin/perf
+    wrapProgram $out/bin/flamegraph \
+      --set-default PERF ${perf}/bin/perf
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = with lib; {
+    description = "Easy flamegraphs for Rust projects and everything else, without Perl or pipes <3";
+    homepage = "https://github.com/flamegraph-rs/flamegraph";
+    license = with licenses; [
+      asl20 # or
+      mit
+    ];
+    maintainers = with maintainers; [
+      killercup
+      matthiasbeyer
+    ];
+  };
+}
diff --git a/pkgs/development/tools/rust/cargo-flamegraph/default.nix b/pkgs/development/tools/rust/cargo-flamegraph/default.nix
deleted file mode 100644
index 63c8b27b195e..000000000000
--- a/pkgs/development/tools/rust/cargo-flamegraph/default.nix
+++ /dev/null
@@ -1,48 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  rustPlatform,
-  makeWrapper,
-  perf,
-  nix-update-script,
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "cargo-flamegraph";
-  version = "0.6.8";
-
-  src = fetchFromGitHub {
-    owner = "flamegraph-rs";
-    repo = "flamegraph";
-    rev = "v${version}";
-    sha256 = "sha256-JGUABNCZhDyTTrjFCRsT+wkuAeZn9mCHCI6XgGYEl7Y=";
-  };
-
-  useFetchCargoVendor = true;
-  cargoHash = "sha256-FjLjEoorbZC2WZ424w2aFLmd4dIfy5s13sR8BSRVNIo=";
-
-  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [ makeWrapper ];
-
-  postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
-    wrapProgram $out/bin/cargo-flamegraph \
-      --set-default PERF ${perf}/bin/perf
-    wrapProgram $out/bin/flamegraph \
-      --set-default PERF ${perf}/bin/perf
-  '';
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = with lib; {
-    description = "Easy flamegraphs for Rust projects and everything else, without Perl or pipes <3";
-    homepage = "https://github.com/flamegraph-rs/flamegraph";
-    license = with licenses; [
-      asl20 # or
-      mit
-    ];
-    maintainers = with maintainers; [
-      killercup
-      matthiasbeyer
-    ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index af08305faa5c..5f030b9e908b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6069,7 +6069,7 @@ with pkgs;
     );
   buildRustCrateHelpers = callPackage ../build-support/rust/build-rust-crate/helpers.nix { };
 
-  cargo-flamegraph = callPackage ../development/tools/rust/cargo-flamegraph {
+  cargo-flamegraph = callPackage ../by-name/ca/cargo-flamegraph/package.nix {
     inherit (linuxPackages) perf;
   };
 
