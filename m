From: "awwpotato" <awwpotato@voidq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] starship: migrate to by-name
Date: Sun, 27 Apr 2025 19:26:12 +0000
Message-ID: <402347.patch.f9cfdf58a7ba@nixpkgs.nixlore.dev>
In-Reply-To: <402347@nixpkgs.nixlore.dev>
References: <402347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402347/commits/f9cfdf58a7bad56bf29387c1d45fc41c972a098c
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b4d2ebf2cada2707c72e2cc74225e46d5cc087d5)
---
 pkgs/by-name/st/starship/package.nix | 81 ++++++++++++++++++++++++++++
 pkgs/tools/misc/starship/default.nix | 81 ----------------------------
 pkgs/top-level/all-packages.nix      |  2 -
 3 files changed, 81 insertions(+), 83 deletions(-)
 create mode 100644 pkgs/by-name/st/starship/package.nix
 delete mode 100644 pkgs/tools/misc/starship/default.nix

diff --git a/pkgs/by-name/st/starship/package.nix b/pkgs/by-name/st/starship/package.nix
new file mode 100644
index 000000000000..efbc1d3e1b14
--- /dev/null
+++ b/pkgs/by-name/st/starship/package.nix
@@ -0,0 +1,81 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  rustPlatform,
+  installShellFiles,
+  cmake,
+  writableTmpDirAsHomeHook,
+  git,
+  nixosTests,
+  buildPackages,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "starship";
+  version = "1.22.1";
+
+  src = fetchFromGitHub {
+    owner = "starship";
+    repo = "starship";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-YoLi4wxBK9TFTtZRm+2N8HO5ZiC3V2GMqKFKKLHq++s=";
+  };
+
+  nativeBuildInputs = [
+    installShellFiles
+    cmake
+  ];
+
+  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [ writableTmpDirAsHomeHook ];
+
+  # tries to access HOME only in aarch64-darwin environment when building mac-notification-sys
+  preBuild = lib.optionalString (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) ''
+    export HOME=$TMPDIR
+  '';
+
+  postInstall =
+    ''
+      presetdir=$out/share/starship/presets/
+      mkdir -p $presetdir
+      cp docs/public/presets/toml/*.toml $presetdir
+    ''
+    + lib.optionalString (stdenv.hostPlatform.emulatorAvailable buildPackages) (
+      let
+        emulator = stdenv.hostPlatform.emulator buildPackages;
+      in
+      ''
+        installShellCompletion --cmd starship \
+          --bash <(${emulator} $out/bin/starship completions bash) \
+          --fish <(${emulator} $out/bin/starship completions fish) \
+          --zsh <(${emulator} $out/bin/starship completions zsh)
+      ''
+    );
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-B2CCrSH2aTcGEX96oBxl/27hNMdDpdd2vxdt0/nlN6I=";
+
+  nativeCheckInputs = [ git ];
+
+  preCheck = ''
+    HOME=$TMPDIR
+  '';
+
+  passthru.tests = {
+    inherit (nixosTests) starship;
+  };
+
+  meta = {
+    description = "Minimal, blazing fast, and extremely customizable prompt for any shell";
+    homepage = "https://starship.rs";
+    downloadPage = "https://github.com/starship/starship";
+    changelog = "https://github.com/starship/starship/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.isc;
+    maintainers = with lib.maintainers; [
+      danth
+      Br1ght0ne
+      Frostman
+    ];
+    mainProgram = "starship";
+  };
+})
diff --git a/pkgs/tools/misc/starship/default.nix b/pkgs/tools/misc/starship/default.nix
deleted file mode 100644
index efbc1d3e1b14..000000000000
--- a/pkgs/tools/misc/starship/default.nix
+++ /dev/null
@@ -1,81 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  rustPlatform,
-  installShellFiles,
-  cmake,
-  writableTmpDirAsHomeHook,
-  git,
-  nixosTests,
-  buildPackages,
-}:
-
-rustPlatform.buildRustPackage (finalAttrs: {
-  pname = "starship";
-  version = "1.22.1";
-
-  src = fetchFromGitHub {
-    owner = "starship";
-    repo = "starship";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-YoLi4wxBK9TFTtZRm+2N8HO5ZiC3V2GMqKFKKLHq++s=";
-  };
-
-  nativeBuildInputs = [
-    installShellFiles
-    cmake
-  ];
-
-  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [ writableTmpDirAsHomeHook ];
-
-  # tries to access HOME only in aarch64-darwin environment when building mac-notification-sys
-  preBuild = lib.optionalString (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) ''
-    export HOME=$TMPDIR
-  '';
-
-  postInstall =
-    ''
-      presetdir=$out/share/starship/presets/
-      mkdir -p $presetdir
-      cp docs/public/presets/toml/*.toml $presetdir
-    ''
-    + lib.optionalString (stdenv.hostPlatform.emulatorAvailable buildPackages) (
-      let
-        emulator = stdenv.hostPlatform.emulator buildPackages;
-      in
-      ''
-        installShellCompletion --cmd starship \
-          --bash <(${emulator} $out/bin/starship completions bash) \
-          --fish <(${emulator} $out/bin/starship completions fish) \
-          --zsh <(${emulator} $out/bin/starship completions zsh)
-      ''
-    );
-
-  useFetchCargoVendor = true;
-  cargoHash = "sha256-B2CCrSH2aTcGEX96oBxl/27hNMdDpdd2vxdt0/nlN6I=";
-
-  nativeCheckInputs = [ git ];
-
-  preCheck = ''
-    HOME=$TMPDIR
-  '';
-
-  passthru.tests = {
-    inherit (nixosTests) starship;
-  };
-
-  meta = {
-    description = "Minimal, blazing fast, and extremely customizable prompt for any shell";
-    homepage = "https://starship.rs";
-    downloadPage = "https://github.com/starship/starship";
-    changelog = "https://github.com/starship/starship/releases/tag/v${finalAttrs.version}";
-    license = lib.licenses.isc;
-    maintainers = with lib.maintainers; [
-      danth
-      Br1ght0ne
-      Frostman
-    ];
-    mainProgram = "starship";
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 21575a571ecd..c2566d9f5216 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14707,8 +14707,6 @@ with pkgs;
 
   scheherazade-new = callPackage ../data/fonts/scheherazade { };
 
-  starship = callPackage ../tools/misc/starship { };
-
   inherit (callPackages ../data/fonts/gdouros { })
     aegan
     aegyptus
