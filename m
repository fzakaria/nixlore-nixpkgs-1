From: "Angelos Stylianidis" <agathangelos.stylianidis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] snarkos: 2.2.7 -> 4.13.1
Date: Thu, 30 Jan 2025 18:49:45 +0000
Message-ID: <378092.patch.b72f6fc78e6b@nixpkgs.nixlore.dev>
In-Reply-To: <378092@nixpkgs.nixlore.dev>
References: <378092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378092/commits/b72f6fc78e6be61370005dbef580550a65240279
X-GitHub-Login: anstylian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../0001-remove-update-subcommand.patch       |  44 +++++++
 .../sn/snarkos/0002-fix-auditable.patch       | 118 ++++++++++++++++++
 pkgs/by-name/sn/snarkos/package.nix           |  92 ++++++++------
 3 files changed, 215 insertions(+), 39 deletions(-)
 create mode 100644 pkgs/by-name/sn/snarkos/0001-remove-update-subcommand.patch
 create mode 100644 pkgs/by-name/sn/snarkos/0002-fix-auditable.patch

diff --git a/pkgs/by-name/sn/snarkos/0001-remove-update-subcommand.patch b/pkgs/by-name/sn/snarkos/0001-remove-update-subcommand.patch
new file mode 100644
index 000000000000..4409cc662567
--- /dev/null
+++ b/pkgs/by-name/sn/snarkos/0001-remove-update-subcommand.patch
@@ -0,0 +1,44 @@
+diff --git i/cli/src/commands/update.rs w/cli/src/commands/update.rs
+--- i/cli/src/commands/update.rs
++++ w/cli/src/commands/update.rs
+@@ -13,8 +13,6 @@
+ // See the License for the specific language governing permissions and
+ // limitations under the License.
+ 
+-use crate::helpers::Updater;
+-
+ use anyhow::Result;
+ use clap::Parser;
+ 
+@@ -35,30 +33,6 @@ pub struct Update {
+ impl Update {
+     /// Update snarkOS.
+     pub fn parse(self) -> Result<String> {
+-        match self.list {
+-            true => match Updater::show_available_releases() {
+-                Ok(output) => Ok(output),
+-                Err(error) => Ok(format!("Failed to list the available versions of snarkOS\n{error}\n")),
+-            },
+-            false => {
+-                let result = Updater::update_to_release(!self.quiet, self.version);
+-                if !self.quiet {
+-                    match result {
+-                        Ok(status) => {
+-                            if status.is_up_to_date() {
+-                                Ok("\nsnarkOS is already on the latest version".to_string())
+-                            } else if status.is_updated() {
+-                                Ok(format!("\nsnarkOS has updated to version {}", status.version()))
+-                            } else {
+-                                Ok(String::new())
+-                            }
+-                        }
+-                        Err(e) => Ok(format!("\nFailed to update snarkOS to the latest version\n{e}\n")),
+-                    }
+-                } else {
+-                    Ok(String::new())
+-                }
+-            }
+-        }
++        Ok("\nSelf update is not supported on Nix.\nPackage must be updated via Nix\n".to_string())
+     }
+ }
diff --git a/pkgs/by-name/sn/snarkos/0002-fix-auditable.patch b/pkgs/by-name/sn/snarkos/0002-fix-auditable.patch
new file mode 100644
index 000000000000..b5ecbfdcd0cc
--- /dev/null
+++ b/pkgs/by-name/sn/snarkos/0002-fix-auditable.patch
@@ -0,0 +1,118 @@
+cargo-auditable evaluates feature names for optional dependencies while
+collecting dependency metadata. snarkOS only exposed snarkos-node-metrics
+through `dep:` entries inside the `metrics` feature, so there was no public
+`snarkos-node-metrics` feature for cargo-auditable to request.
+
+Add explicit aliases that forward `snarkos-node-metrics` to `metrics`.
+Adapted from NixOS/nixpkgs#378092.
+
+diff --git i/cli/Cargo.toml w/cli/Cargo.toml
+--- i/cli/Cargo.toml
++++ w/cli/Cargo.toml
+@@ -27,6 +27,7 @@ locktick = [
+   "snarkvm/locktick"
+ ]
+ metrics = [ "dep:snarkos-node-metrics", "snarkos-node/metrics" ]
++snarkos-node-metrics = [ "metrics" ]
+ cuda = [
+   "snarkvm/cuda",
+   "snarkos-account/cuda",
+diff --git i/node/bft/Cargo.toml w/node/bft/Cargo.toml
+--- i/node/bft/Cargo.toml
++++ w/node/bft/Cargo.toml
+@@ -34,6 +34,7 @@ metrics = [
+   "snarkos-node-bft-ledger-service/metrics",
+   "snarkos-node-network/metrics"
+ ]
++snarkos-node-metrics = [ "metrics" ]
+ cuda = [
+   "snarkvm/cuda",
+   "snarkos-account/cuda",
+diff --git i/node/bft/ledger-service/Cargo.toml w/node/bft/ledger-service/Cargo.toml
+--- i/node/bft/ledger-service/Cargo.toml
++++ w/node/bft/ledger-service/Cargo.toml
+@@ -26,6 +26,7 @@ locktick = [
+   "snarkos-utilities/locktick"
+ ]
+ metrics = [ "dep:snarkos-node-metrics", "snarkvm/metrics" ]
++snarkos-node-metrics = [ "metrics" ]
+ mock = [ "parking_lot", "tracing" ]
+ prover = [ ]
+ cuda = [ "snarkvm/cuda" ]
+diff --git i/node/cdn/Cargo.toml w/node/cdn/Cargo.toml
+--- i/node/cdn/Cargo.toml
++++ w/node/cdn/Cargo.toml
+@@ -30,6 +30,7 @@ locktick = [
+ ]
+ cuda = [ "snarkvm/cuda" ]
+ metrics = [ "dep:snarkos-node-metrics" ]
++snarkos-node-metrics = [ "metrics" ]
+ 
+ [dependencies.anyhow]
+ workspace = true
+diff --git i/node/consensus/Cargo.toml w/node/consensus/Cargo.toml
+--- i/node/consensus/Cargo.toml
++++ w/node/consensus/Cargo.toml
+@@ -27,6 +27,7 @@ locktick = [
+   "snarkvm/locktick"
+ ]
+ metrics = [ "dep:snarkos-node-metrics", "snarkos-node-bft/metrics" ]
++snarkos-node-metrics = [ "metrics" ]
+ cuda = [ "snarkvm/cuda", "snarkos-account/cuda", "snarkos-node-bft-ledger-service/cuda" ]
+ serial = [ 
+   "snarkos-node-bft/serial",
+diff --git i/node/Cargo.toml w/node/Cargo.toml
+--- i/node/Cargo.toml
++++ w/node/Cargo.toml
+@@ -42,6 +42,7 @@ metrics = [
+   "snarkvm/metrics",
+   "snarkvm/rocks"
+ ]
++snarkos-node-metrics = [ "metrics" ]
+ # The compile-time history features no longer select snarkVM code.
+ # The names stay so existing build commands keep resolving.
+ history = []
+diff --git i/node/rest/Cargo.toml w/node/rest/Cargo.toml
+--- i/node/rest/Cargo.toml
++++ w/node/rest/Cargo.toml
+@@ -23,6 +23,7 @@ default = [ ]
+ history = []
+ history-staking-rewards = []
+ metrics = [ "dep:snarkos-node-metrics", "snarkos-node-consensus/metrics" ]
++snarkos-node-metrics = [ "metrics" ]
+ cuda = [ "snarkvm/cuda", "snarkos-node-consensus/cuda", "snarkos-node-router/cuda" ]
+ locktick = [
+   "dep:locktick",
+diff --git i/node/router/Cargo.toml w/node/router/Cargo.toml
+--- i/node/router/Cargo.toml
++++ w/node/router/Cargo.toml
+@@ -28,6 +28,7 @@ locktick = [
+   "snarkos-node-network/locktick"
+ ]
+ metrics = [ "dep:snarkos-node-metrics", "snarkos-node-network/metrics" ]
++snarkos-node-metrics = [ "metrics" ]
+ cuda = [ "snarkvm/cuda", "snarkos-account/cuda" ]
+ serial = [ "snarkos-node-bft-ledger-service/serial" ]
+ 
+diff --git i/node/sync/Cargo.toml w/node/sync/Cargo.toml
+--- i/node/sync/Cargo.toml
++++ w/node/sync/Cargo.toml
+@@ -25,6 +25,7 @@ locktick = [
+ ]
+ serial = ["snarkos-node-bft-ledger-service/serial"]
+ metrics = [ "dep:snarkos-node-metrics", "snarkos-node-network/metrics" ]
++snarkos-node-metrics = [ "metrics" ]
+ cuda = [ "snarkvm/cuda", "snarkos-node-bft-ledger-service/cuda", "snarkos-node-router/cuda" ]
+ test = [ "snarkos-node-sync-locators/test" ]
+ 
+diff --git i/node/tcp/Cargo.toml w/node/tcp/Cargo.toml
+--- i/node/tcp/Cargo.toml
++++ w/node/tcp/Cargo.toml
+@@ -19,6 +19,7 @@ edition = "2024"
+ default = [ ]
+ locktick = [ "dep:locktick", "snarkos-node-metrics/locktick" ]
+ metrics = [ "dep:snarkos-node-metrics" ]
++snarkos-node-metrics = [ "metrics" ]
+ 
+ [dependencies.async-trait]
+ workspace = true
diff --git a/pkgs/by-name/sn/snarkos/package.nix b/pkgs/by-name/sn/snarkos/package.nix
index 05c65f771555..a711264a4d99 100644
--- a/pkgs/by-name/sn/snarkos/package.nix
+++ b/pkgs/by-name/sn/snarkos/package.nix
@@ -1,67 +1,81 @@
 {
-  stdenv,
+  Security ? null,
+  autoPatchelfHook,
+  curl,
+  aws-lc,
   fetchFromGitHub,
   lib,
-  rustPlatform,
-  curl,
-  pkg-config,
+  libgit2,
+  llvmPackages,
+  nix-update-script,
   openssl,
+  pkg-config,
+  rust-jemalloc-sys,
+  rustPlatform,
+  stdenv,
+  versionCheckHook,
+  zstd,
 }:
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "snarkos";
-  version = "2.2.7";
+  version = "4.13.1";
 
   src = fetchFromGitHub {
     owner = "aleo-labs-protocol";
     repo = "snarkOS";
-    rev = "v${version}";
-    sha256 = "sha256-+z9dgg5HdR+Gomug03gI1zdCU6t4SBHkl1Pxoq69wrc=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-tU3H/WQscyBSICR4V/SHKkUZtz5FNcgBFZk8YEX6KZQ=";
   };
 
-  cargoHash = "sha256-riUOxmuXDP5+BPSPu5+cLBP43bZxAqvVG/k5kvThSAs=";
+  patches = [
+    ./0001-remove-update-subcommand.patch
+    ./0002-fix-auditable.patch
+  ];
 
-  # buildAndTestSubdir = "cli";
+  cargoHash = "sha256-1OBYdbxCTlOG6dd5tNfrcaYhqFOUA54Vt+Cp8NWy/QY=";
 
-  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [
+  nativeBuildInputs = [
+    llvmPackages.lld
+  ]
+  ++ (lib.optionals stdenv.hostPlatform.isLinux [
+    autoPatchelfHook
     pkg-config
     rustPlatform.bindgenHook
-  ];
+  ]);
 
-  env = {
-    # Needed to get openssl-sys to use pkg-config.
-    OPENSSL_NO_VENDOR = 1;
-    OPENSSL_LIB_DIR = "${lib.getLib openssl}/lib";
-    OPENSSL_DIR = "${lib.getDev openssl}";
-
-    # TODO check why rust compilation fails by including the rocksdb from nixpkgs
-    # Used by build.rs in the rocksdb-sys crate. If we don't set these, it would
-    # try to build RocksDB from source.
-    # ROCKSDB_INCLUDE_DIR="${rocksdb}/include";
-    # ROCKSDB_LIB_DIR="${rocksdb}/lib";
-  };
-
-  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
+  buildInputs = [
+    aws-lc
+    libgit2
+    openssl
+    stdenv.cc.cc.lib
+    zstd
+  ]
+  ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isx86_64) [
+    rust-jemalloc-sys
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    Security
     curl
   ];
 
-  # some tests are flaky and some need network access
-  # TODO finish filtering the tests to enable them
-  doCheck = !stdenv.hostPlatform.isLinux;
-  # checkFlags = [
-  #   # tries to make a network access
-  #   "--skip=rpc::rpc::tests::test_send_transaction_large"
-  #   # flaky test
-  #   "--skip=helpers::block_requests::tests::test_block_requests_case_2ca"
-  # ];
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+  nativeCheckInputs = [ openssl ];
+
+  passthru.updateScript = nix-update-script { };
+
+  preCheck = ''
+    export LD_LIBRARY_PATH="${lib.makeLibraryPath [ openssl ]}"
+  '';
 
   meta = {
-    # Marked broken 2025-11-28 because it has failed on Hydra for at least one year.
-    broken = true;
     description = "Decentralized Operating System for Zero-Knowledge Applications";
-    homepage = "https://snarkos.org";
+    homepage = "https://github.com/ProvableHQ/snarkOS";
+    changelog = "https://github.com/ProvableHQ/snarkOS/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ happysalada ];
     platforms = lib.platforms.unix;
+    broken = stdenv.hostPlatform.isDarwin;
     mainProgram = "snarkos";
   };
-}
+})
