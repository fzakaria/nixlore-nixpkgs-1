From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rustic-rs: move to by-name
Date: Fri, 02 Aug 2024 12:07:06 +0000
Message-ID: <331757.patch.3f190aaad8bd@nixpkgs.nixlore.dev>
In-Reply-To: <331757@nixpkgs.nixlore.dev>
References: <331757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331757/commits/3f190aaad8bd2014bac2f2733ce763a6052edaec
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is necessary for CI to allow the package to be renamed.
---
 pkgs/by-name/ru/rustic-rs/package.nix   | 54 +++++++++++++++++++++++++
 pkgs/tools/backup/rustic-rs/default.nix | 54 -------------------------
 pkgs/top-level/all-packages.nix         |  2 +-
 3 files changed, 55 insertions(+), 55 deletions(-)
 create mode 100644 pkgs/by-name/ru/rustic-rs/package.nix
 delete mode 100644 pkgs/tools/backup/rustic-rs/default.nix

diff --git a/pkgs/by-name/ru/rustic-rs/package.nix b/pkgs/by-name/ru/rustic-rs/package.nix
new file mode 100644
index 000000000000..b5cae0b17c68
--- /dev/null
+++ b/pkgs/by-name/ru/rustic-rs/package.nix
@@ -0,0 +1,54 @@
+{ lib
+, fetchFromGitHub
+, rustPlatform
+, stdenv
+, Security
+, SystemConfiguration
+, installShellFiles
+, nix-update-script
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "rustic-rs";
+  version = "0.7.0";
+
+  src = fetchFromGitHub {
+    owner = "rustic-rs";
+    repo = "rustic";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-jUAmboJTzX4oJZy9rFiPRbm94bVpZGa0SaqotoCU/Ss=";
+  };
+
+  cargoHash = "sha256-iZuWlYDGGziwb49BfKdt9Ahs6oQ0Ij2iiT0tvL7ZIVk=";
+
+  # At the time of writing, upstream defaults to "self-update" and "webdav".
+  # "self-update" is a self-updater, which we don't want in nixpkgs.
+  buildNoDefaultFeatures = true;
+  buildFeatures = [
+    "webdav"
+  ];
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  buildInputs = lib.optionals stdenv.isDarwin [ Security SystemConfiguration ];
+
+  postInstall = ''
+    for shell in {ba,fi,z}sh; do
+      $out/bin/rustic completions $shell > rustic.$shell
+    done
+
+    installShellCompletion rustic.{ba,fi,z}sh
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    homepage = "https://github.com/rustic-rs/rustic";
+    changelog = "https://github.com/rustic-rs/rustic/blob/${src.rev}/CHANGELOG.md";
+    description = "fast, encrypted, deduplicated backups powered by pure Rust";
+    mainProgram = "rustic";
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+    license = [ lib.licenses.mit lib.licenses.asl20 ];
+    maintainers = [ lib.maintainers.nobbz ];
+  };
+}
diff --git a/pkgs/tools/backup/rustic-rs/default.nix b/pkgs/tools/backup/rustic-rs/default.nix
deleted file mode 100644
index b5cae0b17c68..000000000000
--- a/pkgs/tools/backup/rustic-rs/default.nix
+++ /dev/null
@@ -1,54 +0,0 @@
-{ lib
-, fetchFromGitHub
-, rustPlatform
-, stdenv
-, Security
-, SystemConfiguration
-, installShellFiles
-, nix-update-script
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "rustic-rs";
-  version = "0.7.0";
-
-  src = fetchFromGitHub {
-    owner = "rustic-rs";
-    repo = "rustic";
-    rev = "refs/tags/v${version}";
-    hash = "sha256-jUAmboJTzX4oJZy9rFiPRbm94bVpZGa0SaqotoCU/Ss=";
-  };
-
-  cargoHash = "sha256-iZuWlYDGGziwb49BfKdt9Ahs6oQ0Ij2iiT0tvL7ZIVk=";
-
-  # At the time of writing, upstream defaults to "self-update" and "webdav".
-  # "self-update" is a self-updater, which we don't want in nixpkgs.
-  buildNoDefaultFeatures = true;
-  buildFeatures = [
-    "webdav"
-  ];
-
-  nativeBuildInputs = [ installShellFiles ];
-
-  buildInputs = lib.optionals stdenv.isDarwin [ Security SystemConfiguration ];
-
-  postInstall = ''
-    for shell in {ba,fi,z}sh; do
-      $out/bin/rustic completions $shell > rustic.$shell
-    done
-
-    installShellCompletion rustic.{ba,fi,z}sh
-  '';
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = {
-    homepage = "https://github.com/rustic-rs/rustic";
-    changelog = "https://github.com/rustic-rs/rustic/blob/${src.rev}/CHANGELOG.md";
-    description = "fast, encrypted, deduplicated backups powered by pure Rust";
-    mainProgram = "rustic";
-    platforms = lib.platforms.linux ++ lib.platforms.darwin;
-    license = [ lib.licenses.mit lib.licenses.asl20 ];
-    maintainers = [ lib.maintainers.nobbz ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 83d119d7c6a3..fad4471f0579 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -26095,7 +26095,7 @@ with pkgs;
 
   roon-server = callPackage ../servers/roon-server { };
 
-  rustic-rs = callPackage ../tools/backup/rustic-rs {
+  rustic-rs = callPackage ../by-name/ru/rustic-rs/package.nix {
     inherit (darwin.apple_sdk.frameworks) Security SystemConfiguration;
   };
 
