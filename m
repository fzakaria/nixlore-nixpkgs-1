From: "awwpotato" <awwpotato@voidq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] zee: move to by-name
Date: Sun, 20 Apr 2025 02:55:19 +0000
Message-ID: <400236.patch.8c785010bd8c@nixpkgs.nixlore.dev>
In-Reply-To: <400236@nixpkgs.nixlore.dev>
References: <400236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400236/commits/8c785010bd8cdd484fc04b67618085b3cd7c76c9
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/zee/default.nix     | 43 -------------------
 .../zee/update-ropey-for-rust-1.65.diff       | 28 ------------
 pkgs/by-name/ze/zee/package.nix               | 43 +++++++++++++++++++
 .../ze/zee/update-ropey-for-rust-1.65.diff    | 28 ++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 5 files changed, 71 insertions(+), 73 deletions(-)
 delete mode 100644 pkgs/applications/editors/zee/default.nix
 delete mode 100644 pkgs/applications/editors/zee/update-ropey-for-rust-1.65.diff
 create mode 100644 pkgs/by-name/ze/zee/package.nix
 create mode 100644 pkgs/by-name/ze/zee/update-ropey-for-rust-1.65.diff

diff --git a/pkgs/applications/editors/zee/default.nix b/pkgs/applications/editors/zee/default.nix
deleted file mode 100644
index 8d9a9f0c382f..000000000000
--- a/pkgs/applications/editors/zee/default.nix
+++ /dev/null
@@ -1,43 +0,0 @@
-{
-  lib,
-  rustPlatform,
-  fetchFromGitHub,
-  pkg-config,
-  openssl,
-}:
-
-rustPlatform.buildRustPackage (finalAttrs: {
-  pname = "zee";
-  version = "0.3.2";
-
-  src = fetchFromGitHub {
-    owner = "zee-editor";
-    repo = "zee";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-/9SogKOaXdFDB+e0//lrenTTbfmXqNFGr23L+6Pnm8w=";
-  };
-
-  cargoHash = "sha256-auwbpavF/WZQIE/htYXJ4di6xoRtXkBBkP/Bj4lFp6U=";
-
-  cargoPatches = [
-    # fixed upstream but unreleased
-    ./update-ropey-for-rust-1.65.diff
-  ];
-
-  nativeBuildInputs = [ pkg-config ];
-
-  buildInputs = [ openssl ];
-
-  # disable downloading and building the tree-sitter grammars at build time
-  # grammars can be configured in a config file and installed with `zee --build`
-  # see https://github.com/zee-editor/zee#syntax-highlighting
-  env.ZEE_DISABLE_GRAMMAR_BUILD = 1;
-
-  meta = {
-    description = "Modern text editor for the terminal written in Rust";
-    homepage = "https://github.com/zee-editor/zee";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ booklearner ];
-    mainProgram = "zee";
-  };
-})
diff --git a/pkgs/applications/editors/zee/update-ropey-for-rust-1.65.diff b/pkgs/applications/editors/zee/update-ropey-for-rust-1.65.diff
deleted file mode 100644
index edc3f6baa4b7..000000000000
--- a/pkgs/applications/editors/zee/update-ropey-for-rust-1.65.diff
+++ /dev/null
@@ -1,28 +0,0 @@
-diff --git a/Cargo.lock b/Cargo.lock
-index 7159c28..0fa43c2 100644
---- a/Cargo.lock
-+++ b/Cargo.lock
-@@ -1248,9 +1248,9 @@ dependencies = [
- 
- [[package]]
- name = "ropey"
--version = "1.4.1"
-+version = "1.5.0"
- source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "fa0dd9b26e2a102b33d400b7b7d196c81a4014eb96eda90b1c5b48d7215d9633"
-+checksum = "bbd22239fafefc42138ca5da064f3c17726a80d2379d817a3521240e78dd0064"
- dependencies = [
-  "smallvec",
-  "str_indices",
-@@ -1408,9 +1408,9 @@ checksum = "a2eb9349b6444b326872e140eb1cf5e7c522154d69e7a0ffb0fb81c06b37543f"
- 
- [[package]]
- name = "str_indices"
--version = "0.3.2"
-+version = "0.4.0"
- source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "adfad63a1b47951101cd667a85b2959a62910cf03f814fff25df89c460b873f8"
-+checksum = "9d9199fa80c817e074620be84374a520062ebac833f358d74b37060ce4a0f2c0"
- 
- [[package]]
- name = "strsim"
diff --git a/pkgs/by-name/ze/zee/package.nix b/pkgs/by-name/ze/zee/package.nix
new file mode 100644
index 000000000000..8d9a9f0c382f
--- /dev/null
+++ b/pkgs/by-name/ze/zee/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  openssl,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "zee";
+  version = "0.3.2";
+
+  src = fetchFromGitHub {
+    owner = "zee-editor";
+    repo = "zee";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-/9SogKOaXdFDB+e0//lrenTTbfmXqNFGr23L+6Pnm8w=";
+  };
+
+  cargoHash = "sha256-auwbpavF/WZQIE/htYXJ4di6xoRtXkBBkP/Bj4lFp6U=";
+
+  cargoPatches = [
+    # fixed upstream but unreleased
+    ./update-ropey-for-rust-1.65.diff
+  ];
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ openssl ];
+
+  # disable downloading and building the tree-sitter grammars at build time
+  # grammars can be configured in a config file and installed with `zee --build`
+  # see https://github.com/zee-editor/zee#syntax-highlighting
+  env.ZEE_DISABLE_GRAMMAR_BUILD = 1;
+
+  meta = {
+    description = "Modern text editor for the terminal written in Rust";
+    homepage = "https://github.com/zee-editor/zee";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ booklearner ];
+    mainProgram = "zee";
+  };
+})
diff --git a/pkgs/by-name/ze/zee/update-ropey-for-rust-1.65.diff b/pkgs/by-name/ze/zee/update-ropey-for-rust-1.65.diff
new file mode 100644
index 000000000000..edc3f6baa4b7
--- /dev/null
+++ b/pkgs/by-name/ze/zee/update-ropey-for-rust-1.65.diff
@@ -0,0 +1,28 @@
+diff --git a/Cargo.lock b/Cargo.lock
+index 7159c28..0fa43c2 100644
+--- a/Cargo.lock
++++ b/Cargo.lock
+@@ -1248,9 +1248,9 @@ dependencies = [
+ 
+ [[package]]
+ name = "ropey"
+-version = "1.4.1"
++version = "1.5.0"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "fa0dd9b26e2a102b33d400b7b7d196c81a4014eb96eda90b1c5b48d7215d9633"
++checksum = "bbd22239fafefc42138ca5da064f3c17726a80d2379d817a3521240e78dd0064"
+ dependencies = [
+  "smallvec",
+  "str_indices",
+@@ -1408,9 +1408,9 @@ checksum = "a2eb9349b6444b326872e140eb1cf5e7c522154d69e7a0ffb0fb81c06b37543f"
+ 
+ [[package]]
+ name = "str_indices"
+-version = "0.3.2"
++version = "0.4.0"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "adfad63a1b47951101cd667a85b2959a62910cf03f814fff25df89c460b873f8"
++checksum = "9d9199fa80c817e074620be84374a520062ebac833f358d74b37060ce4a0f2c0"
+ 
+ [[package]]
+ name = "strsim"
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 36d07a6f5e41..798cc1f4f64b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3295,8 +3295,6 @@ with pkgs;
 
   xkcdpass = with python3Packages; toPythonApplication xkcdpass;
 
-  zee = callPackage ../applications/editors/zee { };
-
   zeek = darwin.apple_sdk_11_0.callPackage ../applications/networking/ids/zeek { };
 
   zonemaster-cli = perlPackages.ZonemasterCLI;
