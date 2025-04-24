From: "Winter" <winter@winter.cafe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] rustPlatform.cargoSetupHook: remove references to build directory in binaries
Date: Thu, 24 Apr 2025 00:53:47 +0000
Message-ID: <401281.patch.ecc86b38f6da@nixpkgs.nixlore.dev>
In-Reply-To: <401281@nixpkgs.nixlore.dev>
References: <401281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401281/commits/ecc86b38f6da6f77a85536bdc5a260f4e13136cd
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By default, Rust binaries include debug information (e.g. for the panic
handler) that specifies source file paths. On sandboxed Linux, this isn't
much of an issue since the build will always be in `/build`, but on any
other platform (including sandboxed macOS), this will result in potential
impurities (e.g. when using `--keep-failed` or building multiple derivations
with the same name concurrently).

Luckily, rustc provides an option to remap path prefixes when writing
this debug info, in the form of `--remap-path-prefix`. This allows
the replacement of any path prefix that would be written to the binary.
This change sets this to `$NIX_BUILD_TOP`, falling back to a noop if
there is no `$NIX_BUILD_TOP` during build (as cases where it's unset, like
devshells, don't really benefit from purity).
---
 pkgs/build-support/rust/hooks/cargo-setup-hook.sh |  3 ++-
 pkgs/build-support/rust/hooks/default.nix         | 10 +++++++++-
 2 files changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/rust/hooks/cargo-setup-hook.sh b/pkgs/build-support/rust/hooks/cargo-setup-hook.sh
index 59432b5af376..fe2dd4d39c66 100644
--- a/pkgs/build-support/rust/hooks/cargo-setup-hook.sh
+++ b/pkgs/build-support/rust/hooks/cargo-setup-hook.sh
@@ -32,7 +32,8 @@ cargoSetupPostUnpackHook() {
 EOF
 
     substituteInPlace .cargo/config.toml \
-      --subst-var-by vendor "$cargoDepsCopy"
+      --subst-var-by vendor "$cargoDepsCopy" \
+      --subst-var-by BUILD_TOP "${NIX_BUILD_TOP:-/build}"
 
     echo "Finished cargoSetupPostUnpackHook"
 }
diff --git a/pkgs/build-support/rust/hooks/default.nix b/pkgs/build-support/rust/hooks/default.nix
index 768ad37e2265..3db81343cbe8 100644
--- a/pkgs/build-support/rust/hooks/default.nix
+++ b/pkgs/build-support/rust/hooks/default.nix
@@ -91,6 +91,8 @@
             lib.concatStringsSep ", " (
               [
                 ''"-Ctarget-feature=${if stdenv.targetPlatform.isStatic then "+" else "-"}crt-static"''
+                ''"--remap-path-prefix"''
+                ''"@BUILD_TOP@=/build"''
               ]
               ++ lib.optional (!stdenv.targetPlatform.isx86_32) ''"-Cforce-frame-pointers=yes"''
             )
@@ -100,7 +102,13 @@
           [target."${stdenv.hostPlatform.rust.rustcTarget}"]
           "linker" = "${stdenv.cc}/bin/${stdenv.cc.targetPrefix}cc"
           "rustflags" = [ ${
-            lib.optionalString (!stdenv.hostPlatform.isx86_32) ''"-Cforce-frame-pointers=yes"''
+            lib.concatStringsSep ", " (
+              [
+                ''"--remap-path-prefix"''
+                ''"@BUILD_TOP@=/build"''
+              ]
+              ++ lib.optional (!stdenv.hostPlatform.isx86_32) ''"-Cforce-frame-pointers=yes"''
+            )
           } ]
         '';
     };
