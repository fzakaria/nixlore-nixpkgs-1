From: "yellowhat" <yellowhat46@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] wl-clipboard-rs: add man pages and shell completions
Date: Mon, 25 Nov 2024 14:38:23 +0000
Message-ID: <359015.patch.e01c3b9ff3ca@nixpkgs.nixlore.dev>
In-Reply-To: <359015@nixpkgs.nixlore.dev>
References: <359015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359015/commits/e01c3b9ff3ca83f114daf4e6042c227430e893aa
X-GitHub-Login: yellowhat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wl/wl-clipboard-rs/package.nix | 24 +++++++++++++++++++--
 1 file changed, 22 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wl/wl-clipboard-rs/package.nix b/pkgs/by-name/wl/wl-clipboard-rs/package.nix
index 326774c3ca42..2483c485be06 100644
--- a/pkgs/by-name/wl/wl-clipboard-rs/package.nix
+++ b/pkgs/by-name/wl/wl-clipboard-rs/package.nix
@@ -1,6 +1,7 @@
 { lib
 , rustPlatform
 , fetchFromGitHub
+, installShellFiles
 , pkg-config
 , wayland
 , withNativeLibs ? false
@@ -26,11 +27,15 @@ rustPlatform.buildRustPackage rec {
     "--features=native_lib"
   ];
 
-  nativeBuildInputs = lib.optionals withNativeLibs [
+  nativeBuildInputs = [
+    installShellFiles
+  ] ++ lib.optionals withNativeLibs [
     pkg-config
   ];
 
-  buildInputs = lib.optionals withNativeLibs [
+  buildInputs = [
+    installShellFiles
+  ]++ lib.optionals withNativeLibs [
     wayland
   ];
 
@@ -47,6 +52,21 @@ rustPlatform.buildRustPackage rec {
     "--skip=tests::copy::copy_test"
   ];
 
+  postInstall = ''
+    installManPage target/man/wl-copy.1
+    installManPage target/man/wl-paste.1
+
+    installShellCompletion --cmd wl-copy \
+      --bash target/completions/wl-copy.bash \
+      --fish target/completions/wl-copy.fish \
+      --zsh target/completions/_wl-copy
+
+    installShellCompletion --cmd wl-paste \
+      --bash target/completions/wl-paste.bash \
+      --fish target/completions/wl-paste.fish \
+      --zsh target/completions/_wl-paste
+  '';
+
   meta = with lib; {
     description = "Command-line copy/paste utilities for Wayland, written in Rust";
     homepage = "https://github.com/YaLTeR/wl-clipboard-rs";
