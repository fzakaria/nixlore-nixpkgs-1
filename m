From: "TheSola10" <me@thesola.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] onefetch: migrate to by-name
Date: Sun, 10 Nov 2024 20:50:32 +0000
Message-ID: <355063.patch.922b38af875e@nixpkgs.nixlore.dev>
In-Reply-To: <355063@nixpkgs.nixlore.dev>
References: <355063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355063/commits/922b38af875e055d178eaa2ef94cdfe96fa0ae9a
X-GitHub-Login: Thesola10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/on/onefetch/package.nix          | 81 +++++++++++++++++++
 .../by-name/on/onefetch/zstd-pkg-config.patch | 24 ++++++
 pkgs/tools/misc/onefetch/default.nix          | 65 ---------------
 .../tools/misc/onefetch/zstd-pkg-config.patch | 24 ------
 pkgs/top-level/all-packages.nix               |  5 --
 5 files changed, 105 insertions(+), 94 deletions(-)
 create mode 100644 pkgs/by-name/on/onefetch/package.nix
 create mode 100644 pkgs/by-name/on/onefetch/zstd-pkg-config.patch
 delete mode 100644 pkgs/tools/misc/onefetch/default.nix
 delete mode 100644 pkgs/tools/misc/onefetch/zstd-pkg-config.patch

diff --git a/pkgs/by-name/on/onefetch/package.nix b/pkgs/by-name/on/onefetch/package.nix
new file mode 100644
index 000000000000..54e153f4adf1
--- /dev/null
+++ b/pkgs/by-name/on/onefetch/package.nix
@@ -0,0 +1,81 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  cmake,
+  installShellFiles,
+  pkg-config,
+  zstd,
+  stdenv,
+  darwin,
+  git,
+}:
+
+let
+  inherit (darwin) libresolv;
+  inherit (darwin.apple_sdk.frameworks) CoreFoundation Security;
+in
+rustPlatform.buildRustPackage rec {
+  pname = "onefetch";
+  version = "2.21.0";
+
+  src = fetchFromGitHub {
+    owner = "o2sh";
+    repo = pname;
+    rev = version;
+    hash = "sha256-KQs7b+skXQhHbfHIJkgowNY2FB6oS2V8TQFdkmElC/k=";
+  };
+
+  cargoHash = "sha256-gKA1MMahoaDFia8LR33GG3jRttZzHwpUpFawlCQcy7g=";
+
+  cargoPatches = [
+    # enable pkg-config feature of zstd
+    ./zstd-pkg-config.patch
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    installShellFiles
+    pkg-config
+  ];
+
+  buildInputs =
+    [ zstd ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      CoreFoundation
+      libresolv
+      Security
+    ];
+
+  nativeCheckInputs = [
+    git
+  ];
+
+  preCheck = ''
+    git init
+    git config user.name nixbld
+    git config user.email nixbld@example.com
+    git add .
+    git commit -m test
+  '';
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd onefetch \
+      --bash <($out/bin/onefetch --generate bash) \
+      --fish <($out/bin/onefetch --generate fish) \
+      --zsh <($out/bin/onefetch --generate zsh)
+  '';
+
+  meta = with lib; {
+    description = "Git repository summary on your terminal";
+    homepage = "https://github.com/o2sh/onefetch";
+    changelog = "https://github.com/o2sh/onefetch/blob/v${version}/CHANGELOG.md";
+    license = licenses.mit;
+    maintainers = with maintainers; [
+      Br1ght0ne
+      figsoda
+      kloenk
+    ];
+    mainProgram = "onefetch";
+  };
+}
diff --git a/pkgs/by-name/on/onefetch/zstd-pkg-config.patch b/pkgs/by-name/on/onefetch/zstd-pkg-config.patch
new file mode 100644
index 000000000000..5e85a34d718b
--- /dev/null
+++ b/pkgs/by-name/on/onefetch/zstd-pkg-config.patch
@@ -0,0 +1,24 @@
+diff --git a/Cargo.lock b/Cargo.lock
+index dd0e3e1..5738ec1 100644
+--- a/Cargo.lock
++++ b/Cargo.lock
+@@ -2829,6 +2829,7 @@ dependencies = [
+  "tokei",
+  "typetag",
+  "winres",
++ "zstd",
+ ]
+ 
+ [[package]]
+diff --git a/Cargo.toml b/Cargo.toml
+index a0a2777..ad146cb 100644
+--- a/Cargo.toml
++++ b/Cargo.toml
+@@ -65,6 +65,7 @@ time-humanize = { version = "0.1.3", features = ["time"] }
+ tokei = "12.1.2"
+ typetag = "0.2"
+ parking_lot = "0.12"
++zstd = { version = "*", features = ["pkg-config"] }
+ 
+ [dev-dependencies]
+ criterion = "0.5.1"
diff --git a/pkgs/tools/misc/onefetch/default.nix b/pkgs/tools/misc/onefetch/default.nix
deleted file mode 100644
index 2beca6a81501..000000000000
--- a/pkgs/tools/misc/onefetch/default.nix
+++ /dev/null
@@ -1,65 +0,0 @@
-{ lib
-, rustPlatform
-, fetchFromGitHub
-, cmake
-, installShellFiles
-, pkg-config
-, zstd
-, stdenv
-, CoreFoundation
-, libresolv
-, Security
-, git
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "onefetch";
-  version = "2.21.0";
-
-  src = fetchFromGitHub {
-    owner = "o2sh";
-    repo = pname;
-    rev = version;
-    hash = "sha256-KQs7b+skXQhHbfHIJkgowNY2FB6oS2V8TQFdkmElC/k=";
-  };
-
-  cargoHash = "sha256-gKA1MMahoaDFia8LR33GG3jRttZzHwpUpFawlCQcy7g=";
-
-  cargoPatches = [
-    # enable pkg-config feature of zstd
-    ./zstd-pkg-config.patch
-  ];
-
-  nativeBuildInputs = [ cmake installShellFiles pkg-config ];
-
-  buildInputs = [ zstd ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [ CoreFoundation libresolv Security ];
-
-  nativeCheckInputs = [
-    git
-  ];
-
-  preCheck = ''
-    git init
-    git config user.name nixbld
-    git config user.email nixbld@example.com
-    git add .
-    git commit -m test
-  '';
-
-  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
-    installShellCompletion --cmd onefetch \
-      --bash <($out/bin/onefetch --generate bash) \
-      --fish <($out/bin/onefetch --generate fish) \
-      --zsh <($out/bin/onefetch --generate zsh)
-  '';
-
-  meta = with lib; {
-    description = "Git repository summary on your terminal";
-    homepage = "https://github.com/o2sh/onefetch";
-    changelog = "https://github.com/o2sh/onefetch/blob/v${version}/CHANGELOG.md";
-    license = licenses.mit;
-    maintainers = with maintainers; [ Br1ght0ne figsoda kloenk ];
-    mainProgram = "onefetch";
-  };
-}
diff --git a/pkgs/tools/misc/onefetch/zstd-pkg-config.patch b/pkgs/tools/misc/onefetch/zstd-pkg-config.patch
deleted file mode 100644
index 5e85a34d718b..000000000000
--- a/pkgs/tools/misc/onefetch/zstd-pkg-config.patch
+++ /dev/null
@@ -1,24 +0,0 @@
-diff --git a/Cargo.lock b/Cargo.lock
-index dd0e3e1..5738ec1 100644
---- a/Cargo.lock
-+++ b/Cargo.lock
-@@ -2829,6 +2829,7 @@ dependencies = [
-  "tokei",
-  "typetag",
-  "winres",
-+ "zstd",
- ]
- 
- [[package]]
-diff --git a/Cargo.toml b/Cargo.toml
-index a0a2777..ad146cb 100644
---- a/Cargo.toml
-+++ b/Cargo.toml
-@@ -65,6 +65,7 @@ time-humanize = { version = "0.1.3", features = ["time"] }
- tokei = "12.1.2"
- typetag = "0.2"
- parking_lot = "0.12"
-+zstd = { version = "*", features = ["pkg-config"] }
- 
- [dev-dependencies]
- criterion = "0.5.1"
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 13d3da983e2f..c81b564d53d1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4762,11 +4762,6 @@ with pkgs;
 
   ome_zarr = with python3Packages; toPythonApplication ome-zarr;
 
-  onefetch = callPackage ../tools/misc/onefetch {
-    inherit (darwin) libresolv;
-    inherit (darwin.apple_sdk.frameworks) CoreFoundation Security;
-  };
-
   onlykey = callPackage ../tools/security/onlykey { node_webkit = nwjs; };
 
   openapi-generator-cli = callPackage ../tools/networking/openapi-generator-cli { jre = pkgs.jre_headless; };
