From: "nartsisss" <nartsiss+git@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 015/100] cargo-modules: move to pkgs/by-name
Date: Sat, 26 Oct 2024 00:16:04 +0000
Message-ID: <351309.patch.b03b98b1734f@nixpkgs.nixlore.dev>
In-Reply-To: <351309@nixpkgs.nixlore.dev>
References: <351309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351309/commits/b03b98b1734fb6f3c8bc10f2048e18b4961a7dba
X-GitHub-Login: fbettag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-modules/package.nix     | 52 +++++++++++++++++++
 .../tools/rust/cargo-modules/default.nix      | 52 -------------------
 pkgs/top-level/all-packages.nix               |  1 -
 3 files changed, 52 insertions(+), 53 deletions(-)
 create mode 100644 pkgs/by-name/ca/cargo-modules/package.nix
 delete mode 100644 pkgs/development/tools/rust/cargo-modules/default.nix

diff --git a/pkgs/by-name/ca/cargo-modules/package.nix b/pkgs/by-name/ca/cargo-modules/package.nix
new file mode 100644
index 000000000000..b99b506c6111
--- /dev/null
+++ b/pkgs/by-name/ca/cargo-modules/package.nix
@@ -0,0 +1,52 @@
+{ lib, rustPlatform, fetchFromGitHub, stdenv, darwin }:
+
+rustPlatform.buildRustPackage rec {
+  pname = "cargo-modules";
+  version = "0.19.1";
+
+  src = fetchFromGitHub {
+    owner = "regexident";
+    repo = "cargo-modules";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-2wA34rQHHAvx+5NhmtugnGTMZ2Sj8MNpdkkIJhDK1HM=";
+  };
+
+  cargoHash = "sha256-3R7rFkA2tObJZk5ypWPpMojEZvrDgKZsc1dN1wBJ63A=";
+
+  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
+    darwin.apple_sdk.frameworks.CoreServices
+  ];
+
+  checkFlags = [
+    "--skip=cfg_test::with_tests::smoke"
+    "--skip=cfg_test::without_tests::smoke"
+    "--skip=colors::ansi::smoke"
+    "--skip=colors::plain::smoke"
+    "--skip=colors::truecolor::smoke"
+    "--skip=fields::enum_fields"
+    "--skip=fields::struct_fields"
+    "--skip=fields::tuple_fields"
+    "--skip=fields::union_fields"
+    "--skip=focus_on::glob_path::smoke"
+    "--skip=focus_on::self_path::smoke"
+    "--skip=focus_on::simple_path::smoke"
+    "--skip=focus_on::use_tree::smoke"
+    "--skip=functions::function_body"
+    "--skip=functions::function_inputs"
+    "--skip=functions::function_outputs"
+    "--skip=max_depth::depth_2::smoke"
+    "--skip=selection::no_fns::smoke"
+    "--skip=selection::no_modules::smoke"
+    "--skip=selection::no_traits::smoke"
+    "--skip=selection::no_types::smoke"
+  ];
+
+  meta = with lib; {
+    description = "Cargo plugin for showing a tree-like overview of a crate's modules";
+    mainProgram = "cargo-modules";
+    homepage = "https://github.com/regexident/cargo-modules";
+    changelog = "https://github.com/regexident/cargo-modules/blob/${version}/CHANGELOG.md";
+    license = with licenses; [ mpl20 ];
+    maintainers = with maintainers; [ figsoda rvarago matthiasbeyer ];
+  };
+}
diff --git a/pkgs/development/tools/rust/cargo-modules/default.nix b/pkgs/development/tools/rust/cargo-modules/default.nix
deleted file mode 100644
index b99b506c6111..000000000000
--- a/pkgs/development/tools/rust/cargo-modules/default.nix
+++ /dev/null
@@ -1,52 +0,0 @@
-{ lib, rustPlatform, fetchFromGitHub, stdenv, darwin }:
-
-rustPlatform.buildRustPackage rec {
-  pname = "cargo-modules";
-  version = "0.19.1";
-
-  src = fetchFromGitHub {
-    owner = "regexident";
-    repo = "cargo-modules";
-    rev = "refs/tags/v${version}";
-    hash = "sha256-2wA34rQHHAvx+5NhmtugnGTMZ2Sj8MNpdkkIJhDK1HM=";
-  };
-
-  cargoHash = "sha256-3R7rFkA2tObJZk5ypWPpMojEZvrDgKZsc1dN1wBJ63A=";
-
-  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
-    darwin.apple_sdk.frameworks.CoreServices
-  ];
-
-  checkFlags = [
-    "--skip=cfg_test::with_tests::smoke"
-    "--skip=cfg_test::without_tests::smoke"
-    "--skip=colors::ansi::smoke"
-    "--skip=colors::plain::smoke"
-    "--skip=colors::truecolor::smoke"
-    "--skip=fields::enum_fields"
-    "--skip=fields::struct_fields"
-    "--skip=fields::tuple_fields"
-    "--skip=fields::union_fields"
-    "--skip=focus_on::glob_path::smoke"
-    "--skip=focus_on::self_path::smoke"
-    "--skip=focus_on::simple_path::smoke"
-    "--skip=focus_on::use_tree::smoke"
-    "--skip=functions::function_body"
-    "--skip=functions::function_inputs"
-    "--skip=functions::function_outputs"
-    "--skip=max_depth::depth_2::smoke"
-    "--skip=selection::no_fns::smoke"
-    "--skip=selection::no_modules::smoke"
-    "--skip=selection::no_traits::smoke"
-    "--skip=selection::no_types::smoke"
-  ];
-
-  meta = with lib; {
-    description = "Cargo plugin for showing a tree-like overview of a crate's modules";
-    mainProgram = "cargo-modules";
-    homepage = "https://github.com/regexident/cargo-modules";
-    changelog = "https://github.com/regexident/cargo-modules/blob/${version}/CHANGELOG.md";
-    license = with licenses; [ mpl20 ];
-    maintainers = with maintainers; [ figsoda rvarago matthiasbeyer ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 78432a806ea6..e98649a669c7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15579,7 +15579,6 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) CoreServices Security;
   };
   cargo-limit = callPackage ../development/tools/rust/cargo-limit { };
-  cargo-modules = callPackage ../development/tools/rust/cargo-modules { };
   cargo-mommy = callPackage ../development/tools/rust/cargo-mommy { };
   cargo-msrv = callPackage ../development/tools/rust/cargo-msrv {
     inherit (darwin.apple_sdk.frameworks) Security;
