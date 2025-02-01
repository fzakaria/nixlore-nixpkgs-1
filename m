From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixci: move nixci to by-name and modernize
Date: Sat, 01 Feb 2025 01:49:15 +0000
Message-ID: <378406.patch.752cc5c3dec7@nixpkgs.nixlore.dev>
In-Reply-To: <378406@nixpkgs.nixlore.dev>
References: <378406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378406/commits/752cc5c3dec736bb3e143d78c8116cf64ca92e72
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/ni/nixci/package.nix | 71 +++++++++++++++++++++++++++++++
 pkgs/tools/nix/nixci/default.nix  | 71 -------------------------------
 pkgs/top-level/all-packages.nix   |  2 +-
 3 files changed, 72 insertions(+), 72 deletions(-)
 create mode 100644 pkgs/by-name/ni/nixci/package.nix
 delete mode 100644 pkgs/tools/nix/nixci/default.nix

diff --git a/pkgs/by-name/ni/nixci/package.nix b/pkgs/by-name/ni/nixci/package.nix
new file mode 100644
index 000000000000..7fb0e4879f13
--- /dev/null
+++ b/pkgs/by-name/ni/nixci/package.nix
@@ -0,0 +1,71 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  openssl,
+  pkg-config,
+  Security,
+  SystemConfiguration,
+  IOKit,
+  installShellFiles,
+  nix,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "nixci";
+  version = "1.0.0";
+
+  src = fetchFromGitHub {
+    owner = "srid";
+    repo = "nixci";
+    tag = version;
+    hash = "sha256-0VvZFclqwAcKN95eusQ3lgV0pp1NRUDcVXpVUC0P4QI=";
+  };
+
+  cargoHash = "sha256-trmWeYJNev7jYJtGp9XR/emmQiiI94NM0cPFrAuD7m0=";
+
+  nativeBuildInputs = [
+    pkg-config
+    installShellFiles
+    nix
+  ];
+
+  buildInputs =
+    lib.optionals stdenv.hostPlatform.isLinux [
+      openssl
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      IOKit
+      Security
+      SystemConfiguration
+    ];
+
+  postInstall = ''
+    installShellCompletion --cmd nixci \
+      --bash <($out/bin/nixci completion bash) \
+      --fish <($out/bin/nixci completion fish) \
+      --zsh <($out/bin/nixci completion zsh)
+  '';
+
+  # The rust program expects an environment (at build time) that points to the
+  # devour-flake flake.
+  env.DEVOUR_FLAKE = fetchFromGitHub {
+    owner = "srid";
+    repo = "devour-flake";
+    tag = "v4";
+    hash = "sha256-Vey9n9hIlWiSAZ6CCTpkrL6jt4r2JvT2ik9wa2bjeC0=";
+  };
+
+  meta = {
+    description = "Define and build CI for Nix projects anywhere";
+    homepage = "https://github.com/srid/nixci";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [
+      srid
+      shivaraj-bh
+      rsrohitsingh682
+    ];
+    mainProgram = "nixci";
+  };
+}
diff --git a/pkgs/tools/nix/nixci/default.nix b/pkgs/tools/nix/nixci/default.nix
deleted file mode 100644
index 3e6866df79c7..000000000000
--- a/pkgs/tools/nix/nixci/default.nix
+++ /dev/null
@@ -1,71 +0,0 @@
-{
-  lib,
-  stdenv,
-  rustPlatform,
-  fetchCrate,
-  fetchFromGitHub,
-  openssl,
-  pkg-config,
-  Security,
-  SystemConfiguration,
-  IOKit,
-  installShellFiles,
-  nix,
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "nixci";
-  version = "1.0.0";
-
-  src = fetchCrate {
-    inherit version;
-    pname = "nixci";
-    hash = "sha256-49I09hXYoVo6vzv1b6mkeiFwzfj6g1SkXTL/tCEdOYc=";
-  };
-
-  cargoHash = "sha256-trmWeYJNev7jYJtGp9XR/emmQiiI94NM0cPFrAuD7m0=";
-
-  nativeBuildInputs = [
-    pkg-config
-    installShellFiles
-    nix
-  ];
-
-  buildInputs =
-    lib.optionals stdenv.hostPlatform.isLinux [
-      openssl
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      IOKit
-      Security
-      SystemConfiguration
-    ];
-
-  postInstall = ''
-    installShellCompletion --cmd nixci \
-      --bash <($out/bin/nixci completion bash) \
-      --fish <($out/bin/nixci completion fish) \
-      --zsh <($out/bin/nixci completion zsh)
-  '';
-
-  # The rust program expects an environment (at build time) that points to the
-  # devour-flake flake.
-  env.DEVOUR_FLAKE = fetchFromGitHub {
-    owner = "srid";
-    repo = "devour-flake";
-    rev = "v4";
-    hash = "sha256-Vey9n9hIlWiSAZ6CCTpkrL6jt4r2JvT2ik9wa2bjeC0=";
-  };
-
-  meta = with lib; {
-    description = "Define and build CI for Nix projects anywhere";
-    homepage = "https://github.com/srid/nixci";
-    license = licenses.agpl3Only;
-    maintainers = with maintainers; [
-      srid
-      shivaraj-bh
-      rsrohitsingh682
-    ];
-    mainProgram = "nixci";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c16d3533f94e..f7c6be57a29f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17810,7 +17810,7 @@ with pkgs;
 
   nix-visualize = python3.pkgs.callPackage ../tools/package-management/nix-visualize { };
 
-  nixci = callPackage ../tools/nix/nixci {
+  nixci = callPackage ../by-name/ni/nixci/package.nix {
     inherit (darwin.apple_sdk.frameworks) Security SystemConfiguration IOKit;
   };
 
