From: =?utf-8?q?Jalil_David_Salam=C3=A9_Messina?= <jalil.salame@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] mdbook: move to pkgs/by-name
Date: Wed, 03 Jul 2024 22:58:09 +0000
Message-ID: <324432.patch.2caa06582ca2@nixpkgs.nixlore.dev>
In-Reply-To: <324432@nixpkgs.nixlore.dev>
References: <324432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324432/commits/2caa06582ca2d81da40c01f6e5b809cc134f79b9
X-GitHub-Login: jalil-salame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/md/mdbook/package.nix | 56 ++++++++++++++++++++++++++++++
 pkgs/tools/text/mdbook/default.nix | 56 ------------------------------
 pkgs/top-level/all-packages.nix    |  2 --
 3 files changed, 56 insertions(+), 58 deletions(-)
 create mode 100644 pkgs/by-name/md/mdbook/package.nix
 delete mode 100644 pkgs/tools/text/mdbook/default.nix

diff --git a/pkgs/by-name/md/mdbook/package.nix b/pkgs/by-name/md/mdbook/package.nix
new file mode 100644
index 000000000000..8c33bb64e990
--- /dev/null
+++ b/pkgs/by-name/md/mdbook/package.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  nix,
+  rustPlatform,
+  darwin,
+  CoreServices ? darwin.apple_sdk.frameworks.CoreServices,
+  installShellFiles,
+}:
+let
+  version = "0.4.40";
+in
+rustPlatform.buildRustPackage {
+  inherit version;
+  pname = "mdbook";
+
+  src = fetchFromGitHub {
+    owner = "rust-lang";
+    repo = "mdBook";
+    rev = "refs/tags/v${version}";
+    sha256 = "sha256-GGQK2Mf3EK1rwBMzQkAzWAaK6Fh0Qqqf8dtDjZPxOMA=";
+  };
+
+  cargoHash = "sha256-jriSQHn+Y+EWtwDJeMTAuCCHR7fEtWsErAxbG9a4pts=";
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  buildInputs = lib.optionals stdenv.isDarwin [ CoreServices ];
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd mdbook \
+      --bash <($out/bin/mdbook completions bash) \
+      --fish <($out/bin/mdbook completions fish) \
+      --zsh  <($out/bin/mdbook completions zsh )
+  '';
+
+  passthru = {
+    tests = {
+      inherit nix;
+    };
+  };
+
+  meta = {
+    description = "Create books from MarkDown";
+    mainProgram = "mdbook";
+    homepage = "https://github.com/rust-lang/mdBook";
+    changelog = "https://github.com/rust-lang/mdBook/blob/v${version}/CHANGELOG.md";
+    license = [ lib.licenses.mpl20 ];
+    maintainers = with lib.maintainers; [
+      havvy
+      Frostman
+      matthiasbeyer
+    ];
+  };
+}
diff --git a/pkgs/tools/text/mdbook/default.nix b/pkgs/tools/text/mdbook/default.nix
deleted file mode 100644
index 8c33bb64e990..000000000000
--- a/pkgs/tools/text/mdbook/default.nix
+++ /dev/null
@@ -1,56 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  nix,
-  rustPlatform,
-  darwin,
-  CoreServices ? darwin.apple_sdk.frameworks.CoreServices,
-  installShellFiles,
-}:
-let
-  version = "0.4.40";
-in
-rustPlatform.buildRustPackage {
-  inherit version;
-  pname = "mdbook";
-
-  src = fetchFromGitHub {
-    owner = "rust-lang";
-    repo = "mdBook";
-    rev = "refs/tags/v${version}";
-    sha256 = "sha256-GGQK2Mf3EK1rwBMzQkAzWAaK6Fh0Qqqf8dtDjZPxOMA=";
-  };
-
-  cargoHash = "sha256-jriSQHn+Y+EWtwDJeMTAuCCHR7fEtWsErAxbG9a4pts=";
-
-  nativeBuildInputs = [ installShellFiles ];
-
-  buildInputs = lib.optionals stdenv.isDarwin [ CoreServices ];
-
-  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
-    installShellCompletion --cmd mdbook \
-      --bash <($out/bin/mdbook completions bash) \
-      --fish <($out/bin/mdbook completions fish) \
-      --zsh  <($out/bin/mdbook completions zsh )
-  '';
-
-  passthru = {
-    tests = {
-      inherit nix;
-    };
-  };
-
-  meta = {
-    description = "Create books from MarkDown";
-    mainProgram = "mdbook";
-    homepage = "https://github.com/rust-lang/mdBook";
-    changelog = "https://github.com/rust-lang/mdBook/blob/v${version}/CHANGELOG.md";
-    license = [ lib.licenses.mpl20 ];
-    maintainers = with lib.maintainers; [
-      havvy
-      Frostman
-      matthiasbeyer
-    ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 73b9a169eaa9..445a5e92c058 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9744,8 +9744,6 @@ with pkgs;
 
   md2gemini = with python3.pkgs; toPythonApplication md2gemini;
 
-  mdbook = callPackage ../tools/text/mdbook { };
-
   mdbook-emojicodes = callPackage ../tools/text/mdbook-emojicodes { };
 
   mdbook-epub = callPackage ../tools/text/mdbook-epub {
