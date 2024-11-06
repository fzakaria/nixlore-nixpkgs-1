From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] cargo-risczero: move to by-name
Date: Wed, 06 Nov 2024 04:46:23 +0000
Message-ID: <353953.patch.7a32b49687a6@nixpkgs.nixlore.dev>
In-Reply-To: <353953@nixpkgs.nixlore.dev>
References: <353953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353953/commits/7a32b49687a699fe10b54fa977b486345d1b4464
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-risczero/package.nix    | 41 +++++++++++++++++++
 .../tools/rust/cargo-risczero/default.nix     | 41 -------------------
 pkgs/top-level/all-packages.nix               |  1 -
 3 files changed, 41 insertions(+), 42 deletions(-)
 create mode 100644 pkgs/by-name/ca/cargo-risczero/package.nix
 delete mode 100644 pkgs/development/tools/rust/cargo-risczero/default.nix

diff --git a/pkgs/by-name/ca/cargo-risczero/package.nix b/pkgs/by-name/ca/cargo-risczero/package.nix
new file mode 100644
index 000000000000..bf61c32cf778
--- /dev/null
+++ b/pkgs/by-name/ca/cargo-risczero/package.nix
@@ -0,0 +1,41 @@
+{ lib
+, stdenv
+, fetchCrate
+, rustPlatform
+, pkg-config
+, openssl
+, darwin
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "cargo-risczero";
+  version = "0.17.0";
+
+  src = fetchCrate {
+    inherit pname version;
+    hash = "sha256-UXCZ4l45zcyn2AnfDW6dNdEnXCWL2waNwDTbermgS6M=";
+  };
+
+  cargoHash = "sha256-KkV+ZQAPegbeZKj3ixDSFQEyKwkKeMYceSc27xGtQms=";
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    openssl
+  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    darwin.apple_sdk.frameworks.Security
+  ];
+
+  # The tests require network access which is not available in sandboxed Nix builds.
+  doCheck = false;
+
+  meta = with lib; {
+    description = "Cargo extension to help create, manage, and test RISC Zero projects";
+    mainProgram = "cargo-risczero";
+    homepage = "https://risczero.com";
+    license = with licenses; [ asl20 ];
+    maintainers = with maintainers; [ cameronfyfe ];
+  };
+}
diff --git a/pkgs/development/tools/rust/cargo-risczero/default.nix b/pkgs/development/tools/rust/cargo-risczero/default.nix
deleted file mode 100644
index bf61c32cf778..000000000000
--- a/pkgs/development/tools/rust/cargo-risczero/default.nix
+++ /dev/null
@@ -1,41 +0,0 @@
-{ lib
-, stdenv
-, fetchCrate
-, rustPlatform
-, pkg-config
-, openssl
-, darwin
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "cargo-risczero";
-  version = "0.17.0";
-
-  src = fetchCrate {
-    inherit pname version;
-    hash = "sha256-UXCZ4l45zcyn2AnfDW6dNdEnXCWL2waNwDTbermgS6M=";
-  };
-
-  cargoHash = "sha256-KkV+ZQAPegbeZKj3ixDSFQEyKwkKeMYceSc27xGtQms=";
-
-  nativeBuildInputs = [
-    pkg-config
-  ];
-
-  buildInputs = [
-    openssl
-  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    darwin.apple_sdk.frameworks.Security
-  ];
-
-  # The tests require network access which is not available in sandboxed Nix builds.
-  doCheck = false;
-
-  meta = with lib; {
-    description = "Cargo extension to help create, manage, and test RISC Zero projects";
-    mainProgram = "cargo-risczero";
-    homepage = "https://risczero.com";
-    license = with licenses; [ asl20 ];
-    maintainers = with maintainers; [ cameronfyfe ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1ff8d0027675..85b85f03f56f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15471,7 +15471,6 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) Security;
   };
   cargo-readme = callPackage ../development/tools/rust/cargo-readme { };
-  cargo-risczero = callPackage ../development/tools/rust/cargo-risczero { };
   cargo-run-bin = callPackage ../development/tools/rust/cargo-run-bin {};
   cargo-semver-checks = callPackage ../development/tools/rust/cargo-semver-checks { };
 
