From: "misuzu" <bakalolka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] rustPlatform.maturinBuildHook: specify the interpreter name
Date: Sun, 30 Mar 2025 23:28:58 +0000
Message-ID: <394748.patch.25d19a644185@nixpkgs.nixlore.dev>
In-Reply-To: <394748@nixpkgs.nixlore.dev>
References: <394748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394748/commits/25d19a644185a5202d56cef9d9bf65f462cb5c2e
X-GitHub-Login: notalltim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Required for cross-compilation.
---
 pkgs/build-support/rust/hooks/maturin-build-hook.sh | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/build-support/rust/hooks/maturin-build-hook.sh b/pkgs/build-support/rust/hooks/maturin-build-hook.sh
index 2eab2124e70b..899fc9e32e21 100644
--- a/pkgs/build-support/rust/hooks/maturin-build-hook.sh
+++ b/pkgs/build-support/rust/hooks/maturin-build-hook.sh
@@ -12,6 +12,11 @@ maturinBuildHook() {
         pushd "${buildAndTestSubdir}"
     fi
 
+    # This is a huge hack, but it's the least invasive way
+    # to get the required interpreter name for maturin.
+    local interpreter_path="$(command -v python3 || command -v pypy3)"
+    local interpreter_name="$($interpreter_path -c 'import os; import sysconfig; print(os.path.basename(sysconfig.get_config_var('\''INCLUDEPY'\'')))')"
+
     local flagsArray=(
         "--jobs=$NIX_BUILD_CORES"
         "--offline"
@@ -20,6 +25,7 @@ maturinBuildHook() {
         "--strip"
         "--release"
         "--out" "$dist"
+        "--interpreter" "$interpreter_name"
     )
 
     concatTo flagsArray maturinBuildFlags
