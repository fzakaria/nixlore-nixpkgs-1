From: "Mikael Voss" <mvs@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rustPlatform.cargoInstallHook: support multiple outputs
Date: Sun, 16 Mar 2025 19:36:44 +0000
Message-ID: <390467.patch.9dd5d61ea091@nixpkgs.nixlore.dev>
In-Reply-To: <390467@nixpkgs.nixlore.dev>
References: <390467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390467/commits/9dd5d61ea0910cbd341375fbfc5d63564cb23214
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/rust/hooks/cargo-install-hook.sh | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/build-support/rust/hooks/cargo-install-hook.sh b/pkgs/build-support/rust/hooks/cargo-install-hook.sh
index 4cf7840220a5..ace11a02bea0 100644
--- a/pkgs/build-support/rust/hooks/cargo-install-hook.sh
+++ b/pkgs/build-support/rust/hooks/cargo-install-hook.sh
@@ -1,3 +1,5 @@
+# shellcheck shell=bash disable=SC2154
+
 cargoInstallPostBuildHook() {
     echo "Executing cargoInstallPostBuildHook"
 
@@ -29,19 +31,19 @@ cargoInstallHook() {
       rm -rf "$target/../../${cargoBuildType}"
       ln -srf "$target" "$target/../../"
     done
-    mkdir -p $out/bin $out/lib
+    mkdir -p "${!outputBin}/bin" "${!outputLib}/lib"
 
-    xargs -r cp -t $out/bin <<< $bins
+    xargs -r cp -t "${!outputBin}/bin" <<< $bins
     find $tmpDir \
       -maxdepth 1 \
       -regex ".*\.\(so.[0-9.]+\|so\|a\|dylib\)" \
-      -print0 | xargs -r -0 cp -t $out/lib
+      -print0 | xargs -r -0 cp -t "${!outputLib}/lib"
 
     # If present, copy any .dSYM directories for debugging on darwin
     # https://github.com/NixOS/nixpkgs/issues/330036
-    find "${releaseDir}" -maxdepth 1 -name '*.dSYM' -exec cp -RLt $out/bin/ {} +
+    find "${releaseDir}" -maxdepth 1 -name '*.dSYM' -exec cp -RLt "${!outputBin}/bin/" {} +
 
-    rmdir --ignore-fail-on-non-empty $out/lib $out/bin
+    rmdir --ignore-fail-on-non-empty "${!outputLib}/lib" "${!outputBin}/bin"
     runHook postInstall
 
     echo "Finished cargoInstallHook"
