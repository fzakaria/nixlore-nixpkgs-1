From: "Alex James" <git@alextjam.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] magic-wormhole-rs: migrate to pkgs/by-name
Date: Sun, 08 Dec 2024 01:03:04 +0000
Message-ID: <363002.patch.ae031f193eaa@nixpkgs.nixlore.dev>
In-Reply-To: <363002@nixpkgs.nixlore.dev>
References: <363002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363002/commits/ae031f193eaa05a4c6c0e3449e2a5bb25d361a1c
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/magic-wormhole-rs/package.nix | 44 +++++++++++++++++++
 .../networking/magic-wormhole-rs/default.nix  | 44 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 44 insertions(+), 46 deletions(-)
 create mode 100644 pkgs/by-name/ma/magic-wormhole-rs/package.nix
 delete mode 100644 pkgs/tools/networking/magic-wormhole-rs/default.nix

diff --git a/pkgs/by-name/ma/magic-wormhole-rs/package.nix b/pkgs/by-name/ma/magic-wormhole-rs/package.nix
new file mode 100644
index 000000000000..ab3dba19efc1
--- /dev/null
+++ b/pkgs/by-name/ma/magic-wormhole-rs/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  rustPlatform,
+  libxcb,
+  installShellFiles,
+}:
+rustPlatform.buildRustPackage rec {
+  pname = "magic-wormhole-rs";
+  version = "0.7.4";
+
+  src = fetchFromGitHub {
+    owner = "magic-wormhole";
+    repo = "magic-wormhole.rs";
+    rev = version;
+    sha256 = "sha256-cPFstE442xuNnW8PQZ8y+0sXTaWk3QYjTn3HG+zWzY0=";
+  };
+
+  cargoHash = "sha256-+OcjILDwGg0eybzBgVIZeVelnQatPU6rgd/b6buvTRQ=";
+
+  buildInputs = lib.optionals (!stdenv.hostPlatform.isDarwin) [ libxcb ];
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd wormhole-rs \
+      --bash <($out/bin/wormhole-rs completion bash) \
+      --fish <($out/bin/wormhole-rs completion fish) \
+      --zsh <($out/bin/wormhole-rs completion zsh)
+  '';
+
+  meta = with lib; {
+    description = "Rust implementation of Magic Wormhole, with new features and enhancements";
+    homepage = "https://github.com/magic-wormhole/magic-wormhole.rs";
+    changelog = "https://github.com/magic-wormhole/magic-wormhole.rs/raw/${version}/changelog.md";
+    license = licenses.eupl12;
+    maintainers = with maintainers; [
+      zeri
+      piegames
+    ];
+    mainProgram = "wormhole-rs";
+  };
+}
diff --git a/pkgs/tools/networking/magic-wormhole-rs/default.nix b/pkgs/tools/networking/magic-wormhole-rs/default.nix
deleted file mode 100644
index ab3dba19efc1..000000000000
--- a/pkgs/tools/networking/magic-wormhole-rs/default.nix
+++ /dev/null
@@ -1,44 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  rustPlatform,
-  libxcb,
-  installShellFiles,
-}:
-rustPlatform.buildRustPackage rec {
-  pname = "magic-wormhole-rs";
-  version = "0.7.4";
-
-  src = fetchFromGitHub {
-    owner = "magic-wormhole";
-    repo = "magic-wormhole.rs";
-    rev = version;
-    sha256 = "sha256-cPFstE442xuNnW8PQZ8y+0sXTaWk3QYjTn3HG+zWzY0=";
-  };
-
-  cargoHash = "sha256-+OcjILDwGg0eybzBgVIZeVelnQatPU6rgd/b6buvTRQ=";
-
-  buildInputs = lib.optionals (!stdenv.hostPlatform.isDarwin) [ libxcb ];
-
-  nativeBuildInputs = [ installShellFiles ];
-
-  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
-    installShellCompletion --cmd wormhole-rs \
-      --bash <($out/bin/wormhole-rs completion bash) \
-      --fish <($out/bin/wormhole-rs completion fish) \
-      --zsh <($out/bin/wormhole-rs completion zsh)
-  '';
-
-  meta = with lib; {
-    description = "Rust implementation of Magic Wormhole, with new features and enhancements";
-    homepage = "https://github.com/magic-wormhole/magic-wormhole.rs";
-    changelog = "https://github.com/magic-wormhole/magic-wormhole.rs/raw/${version}/changelog.md";
-    license = licenses.eupl12;
-    maintainers = with maintainers; [
-      zeri
-      piegames
-    ];
-    mainProgram = "wormhole-rs";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 055bf80e55b1..48d4e339562c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14662,8 +14662,6 @@ with pkgs;
 
   magic-wormhole = with python3Packages; toPythonApplication magic-wormhole;
 
-  magic-wormhole-rs = callPackage ../tools/networking/magic-wormhole-rs { };
-
   magnetophonDSP = lib.recurseIntoAttrs {
     CharacterCompressor = callPackage ../applications/audio/magnetophonDSP/CharacterCompressor { };
     CompBus = callPackage ../applications/audio/magnetophonDSP/CompBus { };
