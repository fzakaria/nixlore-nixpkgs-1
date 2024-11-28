From: "Alex James" <git@alextjam.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] cargo-clone: migrate to pkgs/by-name
Date: Thu, 28 Nov 2024 06:01:44 +0000
Message-ID: <359737.patch.e054ad4f4d57@nixpkgs.nixlore.dev>
In-Reply-To: <359737@nixpkgs.nixlore.dev>
References: <359737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359737/commits/e054ad4f4d570fda73b784809c75e4a7a5ffb65b
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-clone/package.nix       | 51 +++++++++++++++++++
 .../tools/rust/cargo-clone/default.nix        | 51 -------------------
 pkgs/top-level/all-packages.nix               |  1 -
 3 files changed, 51 insertions(+), 52 deletions(-)
 create mode 100644 pkgs/by-name/ca/cargo-clone/package.nix
 delete mode 100644 pkgs/development/tools/rust/cargo-clone/default.nix

diff --git a/pkgs/by-name/ca/cargo-clone/package.nix b/pkgs/by-name/ca/cargo-clone/package.nix
new file mode 100644
index 000000000000..942d550fb912
--- /dev/null
+++ b/pkgs/by-name/ca/cargo-clone/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  openssl,
+  stdenv,
+  zlib,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "cargo-clone";
+  version = "1.2.3";
+
+  src = fetchFromGitHub {
+    owner = "janlikar";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-kK0J1Vfx1T17CgZ3DV9kQbAUxk4lEfje5p6QvdBS5VQ=";
+  };
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-IbNwlVKGsi70G+ATimRZbHbW91vFddQl//dfAM6JO8I=";
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs =
+    [ openssl ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      zlib
+    ];
+
+  # requires internet access
+  doCheck = false;
+
+  meta = with lib; {
+    description = "Cargo subcommand to fetch the source code of a Rust crate";
+    mainProgram = "cargo-clone";
+    homepage = "https://github.com/janlikar/cargo-clone";
+    changelog = "https://github.com/janlikar/cargo-clone/blob/v${version}/CHANGELOG.md";
+    license = with licenses; [
+      asl20
+      mit
+    ];
+    maintainers = with maintainers; [
+      figsoda
+      matthiasbeyer
+      janlikar
+    ];
+  };
+}
diff --git a/pkgs/development/tools/rust/cargo-clone/default.nix b/pkgs/development/tools/rust/cargo-clone/default.nix
deleted file mode 100644
index 942d550fb912..000000000000
--- a/pkgs/development/tools/rust/cargo-clone/default.nix
+++ /dev/null
@@ -1,51 +0,0 @@
-{
-  lib,
-  rustPlatform,
-  fetchFromGitHub,
-  pkg-config,
-  openssl,
-  stdenv,
-  zlib,
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "cargo-clone";
-  version = "1.2.3";
-
-  src = fetchFromGitHub {
-    owner = "janlikar";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "sha256-kK0J1Vfx1T17CgZ3DV9kQbAUxk4lEfje5p6QvdBS5VQ=";
-  };
-
-  useFetchCargoVendor = true;
-  cargoHash = "sha256-IbNwlVKGsi70G+ATimRZbHbW91vFddQl//dfAM6JO8I=";
-
-  nativeBuildInputs = [ pkg-config ];
-
-  buildInputs =
-    [ openssl ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      zlib
-    ];
-
-  # requires internet access
-  doCheck = false;
-
-  meta = with lib; {
-    description = "Cargo subcommand to fetch the source code of a Rust crate";
-    mainProgram = "cargo-clone";
-    homepage = "https://github.com/janlikar/cargo-clone";
-    changelog = "https://github.com/janlikar/cargo-clone/blob/v${version}/CHANGELOG.md";
-    license = with licenses; [
-      asl20
-      mit
-    ];
-    maintainers = with maintainers; [
-      figsoda
-      matthiasbeyer
-      janlikar
-    ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6459798b629d..b677f81c4239 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6562,7 +6562,6 @@ with pkgs;
 
   defaultCrateOverrides = callPackage ../build-support/rust/default-crate-overrides.nix { };
 
-  cargo-clone = callPackage ../development/tools/rust/cargo-clone { };
   cargo-codspeed = callPackage ../development/tools/rust/cargo-codspeed {
     rustPlatform = makeRustPlatform {
       stdenv = if stdenv.hostPlatform.isDarwin then overrideSDK stdenv "11.0" else stdenv;
