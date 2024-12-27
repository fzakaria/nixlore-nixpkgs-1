From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cargoCheckHook: pass test-threads using an environment variable
Date: Fri, 27 Dec 2024 17:24:32 +0000
Message-ID: <368593.patch.ac76f1e16c46@nixpkgs.nixlore.dev>
In-Reply-To: <368593@nixpkgs.nixlore.dev>
References: <368593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368593/commits/ac76f1e16c46f3f1b772918a2187a89785bfc4f4
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: lucasew <lucas59356@gmail.com>
---
 pkgs/build-support/rust/hooks/cargo-check-hook.sh | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/build-support/rust/hooks/cargo-check-hook.sh b/pkgs/build-support/rust/hooks/cargo-check-hook.sh
index 965e2b451447..168a7e933ff0 100644
--- a/pkgs/build-support/rust/hooks/cargo-check-hook.sh
+++ b/pkgs/build-support/rust/hooks/cargo-check-hook.sh
@@ -11,10 +11,9 @@ cargoCheckHook() {
 
     local flagsArray=("-j" "$NIX_BUILD_CORES")
 
-    if [[ -z ${dontUseCargoParallelTests-} ]]; then
-        prependToVar checkFlags "--test-threads=$NIX_BUILD_CORES"
-    else
-        prependToVar checkFlags "--test-threads=1"
+    export RUST_TEST_THREADS=$NIX_BUILD_CORES
+    if [[ ! -z ${dontUseCargoParallelTests-} ]]; then
+        RUST_TEST_THREADS=1
     fi
 
     if [ "${cargoCheckType}" != "debug" ]; then
