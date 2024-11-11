From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildRustPackage: remove unused `patchRegistryDeps`
Date: Mon, 11 Nov 2024 19:04:47 +0000
Message-ID: <355252.patch.4b712c8f6fab@nixpkgs.nixlore.dev>
In-Reply-To: <355252@nixpkgs.nixlore.dev>
References: <355252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355252/commits/4b712c8f6fab7e98cb2742ed180b4c16fa0f0fc9
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/rust/build-rust-package/default.nix    | 2 --
 .../build-rust-package/patch-registry-deps/pkg-config     | 8 --------
 2 files changed, 10 deletions(-)
 delete mode 100644 pkgs/build-support/rust/build-rust-package/patch-registry-deps/pkg-config

diff --git a/pkgs/build-support/rust/build-rust-package/default.nix b/pkgs/build-support/rust/build-rust-package/default.nix
index 6ce4cadfd1cf..0000fec4f63f 100644
--- a/pkgs/build-support/rust/build-rust-package/default.nix
+++ b/pkgs/build-support/rust/build-rust-package/default.nix
@@ -116,8 +116,6 @@ stdenv.mkDerivation ((removeAttrs args [ "depsExtraArgs" "cargoUpdateHook" "carg
 
   cargoCheckFeatures = checkFeatures;
 
-  patchRegistryDeps = ./patch-registry-deps;
-
   nativeBuildInputs = nativeBuildInputs ++ lib.optionals auditable [
     (buildPackages.cargo-auditable-cargo-wrapper.override {
       inherit cargo cargo-auditable;
diff --git a/pkgs/build-support/rust/build-rust-package/patch-registry-deps/pkg-config b/pkgs/build-support/rust/build-rust-package/patch-registry-deps/pkg-config
deleted file mode 100644
index fbb094304587..000000000000
--- a/pkgs/build-support/rust/build-rust-package/patch-registry-deps/pkg-config
+++ /dev/null
@@ -1,8 +0,0 @@
-for dir in pkg-config-*; do
-    [ -d "$dir" ] || continue
-
-    echo "Patching pkg-config registry dep"
-
-    substituteInPlace "$dir/src/lib.rs" \
-        --replace '"/usr"' '"'"$NIX_STORE"'/"'
-done
