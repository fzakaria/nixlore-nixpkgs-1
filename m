From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] starship: Migrate to by-name
Date: Tue, 08 Apr 2025 15:22:46 +0000
Message-ID: <397136.patch.57aa8a4e0bc0@nixpkgs.nixlore.dev>
In-Reply-To: <397136@nixpkgs.nixlore.dev>
References: <397136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397136/commits/57aa8a4e0bc0a6dd7f3e05bbaff2ad70b6c930d2
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/starship/package.nix | 70 +++++++++++++++++++++++
 pkgs/tools/misc/starship/default.nix | 84 ----------------------------
 pkgs/top-level/all-packages.nix      |  4 --
 3 files changed, 70 insertions(+), 88 deletions(-)
 create mode 100644 pkgs/by-name/st/starship/package.nix
 delete mode 100644 pkgs/tools/misc/starship/default.nix

diff --git a/pkgs/by-name/st/starship/package.nix b/pkgs/by-name/st/starship/package.nix
new file mode 100644
index 000000000000..e86df05bcb2c
--- /dev/null
+++ b/pkgs/by-name/st/starship/package.nix
@@ -0,0 +1,70 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  rustPlatform,
+  installShellFiles,
+  cmake,
+  git,
+  nixosTests,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "starship";
+  version = "1.22.1";
+
+  src = fetchFromGitHub {
+    owner = "starship";
+    repo = "starship";
+    rev = "v${version}";
+    hash = "sha256-YoLi4wxBK9TFTtZRm+2N8HO5ZiC3V2GMqKFKKLHq++s=";
+  };
+
+  nativeBuildInputs = [
+    installShellFiles
+    cmake
+  ];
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
+    + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+      installShellCompletion --cmd starship \
+        --bash <($out/bin/starship completions bash) \
+        --fish <($out/bin/starship completions fish) \
+        --zsh <($out/bin/starship completions zsh)
+    '';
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
+  meta = with lib; {
+    description = "Minimal, blazing fast, and extremely customizable prompt for any shell";
+    homepage = "https://starship.rs";
+    license = licenses.isc;
+    maintainers = with maintainers; [
+      danth
+      Br1ght0ne
+      Frostman
+    ];
+    mainProgram = "starship";
+  };
+}
diff --git a/pkgs/tools/misc/starship/default.nix b/pkgs/tools/misc/starship/default.nix
deleted file mode 100644
index 094be04ce9a3..000000000000
--- a/pkgs/tools/misc/starship/default.nix
+++ /dev/null
@@ -1,84 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  rustPlatform,
-  installShellFiles,
-  cmake,
-  git,
-  nixosTests,
-  Security,
-  Foundation,
-  Cocoa,
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "starship";
-  version = "1.22.1";
-
-  src = fetchFromGitHub {
-    owner = "starship";
-    repo = "starship";
-    rev = "v${version}";
-    hash = "sha256-YoLi4wxBK9TFTtZRm+2N8HO5ZiC3V2GMqKFKKLHq++s=";
-  };
-
-  nativeBuildInputs = [
-    installShellFiles
-    cmake
-  ];
-
-  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
-    Security
-    Foundation
-    Cocoa
-  ];
-
-  NIX_LDFLAGS = lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) [
-    "-framework"
-    "AppKit"
-  ];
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
-    + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
-      installShellCompletion --cmd starship \
-        --bash <($out/bin/starship completions bash) \
-        --fish <($out/bin/starship completions fish) \
-        --zsh <($out/bin/starship completions zsh)
-    '';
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
-  meta = with lib; {
-    description = "Minimal, blazing fast, and extremely customizable prompt for any shell";
-    homepage = "https://starship.rs";
-    license = licenses.isc;
-    maintainers = with maintainers; [
-      danth
-      Br1ght0ne
-      Frostman
-    ];
-    mainProgram = "starship";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5f4800846b36..4688dc8e0a77 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13644,10 +13644,6 @@ with pkgs;
     version = "4.300";
   };
 
-  starship = callPackage ../tools/misc/starship {
-    inherit (darwin.apple_sdk.frameworks) Security Foundation Cocoa;
-  };
-
   inherit (callPackages ../data/fonts/gdouros { })
     aegan
     aegyptus
