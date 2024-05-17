From: "Gabriel Fontes" <hi@m7.rs>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] rust/cargo-check-hook: set RUST_TEST_THREADS
Date: Fri, 17 May 2024 18:52:29 +0000
Message-ID: <312505.patch.d27ab8605c42@nixpkgs.nixlore.dev>
In-Reply-To: <312505@nixpkgs.nixlore.dev>
References: <312505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312505/commits/d27ab8605c428bf0335dbd583040e5de59906132
X-GitHub-Login: Misterio77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some integration tests capture CLI arguments, and thus fail with our
current approach of setting `--test-threads`. This commit changes
cargo-check-hook implementation to use `RUST_TEST_THREADS` environment
variable instead.
---
 doc/languages-frameworks/rust.section.md          | 5 +++--
 pkgs/build-support/rust/hooks/cargo-check-hook.sh | 5 ++---
 2 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/doc/languages-frameworks/rust.section.md b/doc/languages-frameworks/rust.section.md
index 8a1007b7bb8a..7fa7c111d1e0 100644
--- a/doc/languages-frameworks/rust.section.md
+++ b/doc/languages-frameworks/rust.section.md
@@ -380,8 +380,9 @@ rustPlatform.buildRustPackage {
 
 #### Setting `test-threads` {#setting-test-threads}
 
-`buildRustPackage` will use parallel test threads by default,
-sometimes it may be necessary to disable this so the tests run consecutively.
+`buildRustPackage` will use parallel test threads by default (by setting
+`RUST_TEST_THREADS`), sometimes it may be necessary to disable this so the
+tests run consecutively.
 
 ```nix
 rustPlatform.buildRustPackage {
diff --git a/pkgs/build-support/rust/hooks/cargo-check-hook.sh b/pkgs/build-support/rust/hooks/cargo-check-hook.sh
index 971a140ec178..10880a218ba3 100644
--- a/pkgs/build-support/rust/hooks/cargo-check-hook.sh
+++ b/pkgs/build-support/rust/hooks/cargo-check-hook.sh
@@ -11,9 +11,9 @@ cargoCheckHook() {
     fi
 
     if [[ -z ${dontUseCargoParallelTests-} ]]; then
-        threads=$NIX_BUILD_CORES
+        export RUST_TEST_THREADS=$NIX_BUILD_CORES
     else
-        threads=1
+        export RUST_TEST_THREADS=1
     fi
 
     if [ "${cargoCheckType}" != "debug" ]; then
@@ -36,7 +36,6 @@ cargoCheckHook() {
         cargo test \
               -j $NIX_BUILD_CORES \
               ${argstr} -- \
-              --test-threads=${threads} \
               ${checkFlags} \
               ${checkFlagsArray+"${checkFlagsArray[@]}"}
     )
