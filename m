From: "Yaroslav Bolyukin" <iam@lach.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] neondb-pg-ext: draft
Date: Thu, 21 Dec 2023 18:56:33 +0000
Message-ID: <275877.patch.26eb1a28f92d@nixpkgs.nixlore.dev>
In-Reply-To: <275877@nixpkgs.nixlore.dev>
References: <275877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275877/commits/26eb1a28f92ddee719a632f7cf345e2d09ef06a7
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/neondb-pg-ext/package.nix | 111 ++++++++++++++++++++++
 1 file changed, 111 insertions(+)
 create mode 100644 pkgs/by-name/ne/neondb-pg-ext/package.nix

diff --git a/pkgs/by-name/ne/neondb-pg-ext/package.nix b/pkgs/by-name/ne/neondb-pg-ext/package.nix
new file mode 100644
index 000000000000..bf215d4d020a
--- /dev/null
+++ b/pkgs/by-name/ne/neondb-pg-ext/package.nix
@@ -0,0 +1,111 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  rustPlatform,
+  cargo,
+  rustc,
+  pkg-config,
+  protobuf,
+  llvmPackages,
+  curl,
+  openssl,
+  postgresql_17_neon,
+  postgresql_neon ? postgresql_17_neon,
+}:
+
+let
+  version = "9129";
+  src = fetchFromGitHub {
+    owner = "neondatabase";
+    repo = "neon";
+    rev = "release-${version}";
+    hash = "sha256-n5o4mHs6JJHTDTY0TnzRg3lKpSQKzYEe1nIXFGkRJJw=";
+  };
+  pgConfig = "${postgresql_neon.pg_config}/bin/pg_config";
+  clangBin = lib.getExe' llvmPackages.clang "clang";
+in
+
+stdenv.mkDerivation {
+  pname = "neondb-pg-ext-${lib.versions.major postgresql_neon.version}";
+  inherit version src;
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit src;
+    hash = "sha256-C9EatnwZr+QjIzGa44bZPjMJptKLrpjCL2ZXJ+jpAeU=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    rustPlatform.cargoSetupHook
+    cargo
+    rustc
+    rustPlatform.bindgenHook
+    pkg-config
+    protobuf
+  ];
+
+  buildInputs = [
+    postgresql_neon
+    curl
+    openssl
+  ];
+
+  # Make clang available for cc-rs without overriding stdenv's CC
+  postPatch = ''
+    mkdir -p .bin
+    ln -s ${clangBin} .bin/clang
+    ln -s ${clangBin} .bin/clang++
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+    export PATH="$PWD/.bin:$PATH"
+    for ext in neon neon_rmgr neon_utils neon_test_utils neon_walredo; do
+      make -C pgxn/$ext \
+        PG_CONFIG=${pgConfig} \
+        NEON_CARGO_ARTIFACT_TARGET_DIR=$PWD/target/release \
+        CARGO_PROFILE=--release
+    done
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    export PATH="$PWD/.bin:$PATH"
+    for ext in neon neon_rmgr neon_utils neon_test_utils neon_walredo; do
+      make -C pgxn/$ext \
+        PG_CONFIG=${pgConfig} \
+        NEON_CARGO_ARTIFACT_TARGET_DIR=$PWD/target/release \
+        install DESTDIR=$out
+    done
+
+    if [[ -d "$out${postgresql_neon}" ]]; then
+      cp -alt "$out" "$out${postgresql_neon}"/*
+      rm -r "$out${postgresql_neon}"
+    fi
+    if [[ -d "$out${postgresql_neon.dev}" ]]; then
+      cp -alt "$out" "$out${postgresql_neon.dev}"/*
+      rm -r "$out${postgresql_neon.dev}"
+    fi
+    if [[ -d "$out${postgresql_neon.lib}" ]]; then
+      cp -alt "$out" "$out${postgresql_neon.lib}"/*
+      rm -r "$out${postgresql_neon.lib}"
+    fi
+    if [[ -d "$out/nix/store" ]]; then
+      rmdir --ignore-fail-on-non-empty "$out/nix/store" "$out/nix" || true
+    fi
+    runHook postInstall
+  '';
+
+  doCheck = false;
+
+  meta = {
+    homepage = "https://neon.tech/";
+    description = "PostgreSQL extensions for Neon serverless database";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ lach ];
+    platforms = lib.platforms.linux;
+  };
+}
