From: "isabel" <isabel@isabelroses.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 038/100] biome: move to pkgs/by-name
Date: Fri, 12 Jul 2024 19:30:57 +0000
Message-ID: <326636.patch.e8573eb32fc1@nixpkgs.nixlore.dev>
In-Reply-To: <326636@nixpkgs.nixlore.dev>
References: <326636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326636/commits/e8573eb32fc132d1c90028c28da1ceb2ab5858d3
X-GitHub-Login: name-snrl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/biome/package.nix        | 69 ++++++++++++++++++++++++
 pkgs/development/tools/biome/default.nix | 69 ------------------------
 pkgs/top-level/all-packages.nix          |  2 -
 3 files changed, 69 insertions(+), 71 deletions(-)
 create mode 100644 pkgs/by-name/bi/biome/package.nix
 delete mode 100644 pkgs/development/tools/biome/default.nix

diff --git a/pkgs/by-name/bi/biome/package.nix b/pkgs/by-name/bi/biome/package.nix
new file mode 100644
index 000000000000..aa8a2855882f
--- /dev/null
+++ b/pkgs/by-name/bi/biome/package.nix
@@ -0,0 +1,69 @@
+{ lib
+, rustPlatform
+, fetchFromGitHub
+, pkg-config
+, libgit2
+, rust-jemalloc-sys
+, zlib
+, stdenv
+, darwin
+, git
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "biome";
+  version = "1.8.3";
+
+  src = fetchFromGitHub {
+    owner = "biomejs";
+    repo = "biome";
+    rev = "cli/v${version}";
+    hash = "sha256-6/RYuaR4HBXLI7eKysyRcSOxONFlChpQuhzWHAlx2CM=";
+  };
+
+  cargoHash = "sha256-ytGbiDamxkTCPjNTBMsW1YjK+qMZfktGG5mVUVdKV5I=";
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    libgit2
+    rust-jemalloc-sys
+    zlib
+  ] ++ lib.optionals stdenv.isDarwin [
+    darwin.apple_sdk.frameworks.Security
+  ];
+
+  nativeCheckInputs = [
+    git
+  ];
+
+  cargoBuildFlags = [ "-p=biome_cli" ];
+  cargoTestFlags = cargoBuildFlags ++
+    # skip a broken test from v1.7.3 release
+    # this will be removed on the next version
+    [ "-- --skip=diagnostics::test::termination_diagnostic_size" ];
+
+  env = {
+    BIOME_VERSION = version;
+    LIBGIT2_NO_VENDOR = 1;
+  };
+
+  preCheck = ''
+    # tests assume git repository
+    git init
+
+    # tests assume $BIOME_VERSION is unset
+    unset BIOME_VERSION
+  '';
+
+  meta = with lib; {
+    description = "Toolchain of the web";
+    homepage = "https://biomejs.dev/";
+    changelog = "https://github.com/biomejs/biome/blob/${src.rev}/CHANGELOG.md";
+    license = licenses.mit;
+    maintainers = with maintainers; [ figsoda ];
+    mainProgram = "biome";
+  };
+}
diff --git a/pkgs/development/tools/biome/default.nix b/pkgs/development/tools/biome/default.nix
deleted file mode 100644
index aa8a2855882f..000000000000
--- a/pkgs/development/tools/biome/default.nix
+++ /dev/null
@@ -1,69 +0,0 @@
-{ lib
-, rustPlatform
-, fetchFromGitHub
-, pkg-config
-, libgit2
-, rust-jemalloc-sys
-, zlib
-, stdenv
-, darwin
-, git
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "biome";
-  version = "1.8.3";
-
-  src = fetchFromGitHub {
-    owner = "biomejs";
-    repo = "biome";
-    rev = "cli/v${version}";
-    hash = "sha256-6/RYuaR4HBXLI7eKysyRcSOxONFlChpQuhzWHAlx2CM=";
-  };
-
-  cargoHash = "sha256-ytGbiDamxkTCPjNTBMsW1YjK+qMZfktGG5mVUVdKV5I=";
-
-  nativeBuildInputs = [
-    pkg-config
-  ];
-
-  buildInputs = [
-    libgit2
-    rust-jemalloc-sys
-    zlib
-  ] ++ lib.optionals stdenv.isDarwin [
-    darwin.apple_sdk.frameworks.Security
-  ];
-
-  nativeCheckInputs = [
-    git
-  ];
-
-  cargoBuildFlags = [ "-p=biome_cli" ];
-  cargoTestFlags = cargoBuildFlags ++
-    # skip a broken test from v1.7.3 release
-    # this will be removed on the next version
-    [ "-- --skip=diagnostics::test::termination_diagnostic_size" ];
-
-  env = {
-    BIOME_VERSION = version;
-    LIBGIT2_NO_VENDOR = 1;
-  };
-
-  preCheck = ''
-    # tests assume git repository
-    git init
-
-    # tests assume $BIOME_VERSION is unset
-    unset BIOME_VERSION
-  '';
-
-  meta = with lib; {
-    description = "Toolchain of the web";
-    homepage = "https://biomejs.dev/";
-    changelog = "https://github.com/biomejs/biome/blob/${src.rev}/CHANGELOG.md";
-    license = licenses.mit;
-    maintainers = with maintainers; [ figsoda ];
-    mainProgram = "biome";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a5f76ffe5856..73bb0c79c906 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6692,8 +6692,6 @@ with pkgs;
 
   biodiff = callPackage ../development/tools/biodiff { };
 
-  biome = callPackage ../development/tools/biome { };
-
   biosdevname = callPackage ../tools/networking/biosdevname { };
 
   bluetooth_battery = python3Packages.callPackage ../applications/misc/bluetooth_battery { };
