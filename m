From: "Tom van Dijk" <18gatenmaker6@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] evcxr: remove mold on darwin by default
Date: Wed, 14 May 2025 17:48:43 +0000
Message-ID: <407087.patch.8ddb97b75af6@nixpkgs.nixlore.dev>
In-Reply-To: <407087@nixpkgs.nixlore.dev>
References: <407087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407087/commits/8ddb97b75af67cbddb8f08e7b6ab321c9dae6617
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ev/evcxr/package.nix | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ev/evcxr/package.nix b/pkgs/by-name/ev/evcxr/package.nix
index 3ac0a2963e1e..581420e88300 100644
--- a/pkgs/by-name/ev/evcxr/package.nix
+++ b/pkgs/by-name/ev/evcxr/package.nix
@@ -12,6 +12,9 @@
   mold,
   rustc,
   nix-update-script,
+
+  # On non-darwin, `mold` is the default linker, but it's broken on Darwin.
+  withMold ? with stdenv.hostPlatform; isUnix && !isDarwin,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -67,12 +70,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
       wrap = exe: ''
         wrapProgram $out/bin/${exe} \
           --prefix PATH : ${
-            lib.makeBinPath [
-              cargo
-              gcc
-              mold # fix fatal error: "unknown command line option: -run"
-              rustc # requires rust edition 2024
-            ]
+            lib.makeBinPath (
+              [
+                cargo
+                gcc
+                rustc
+              ]
+              ++ lib.optional withMold mold
+            )
           } \
           --set-default RUST_SRC_PATH "$RUST_SRC_PATH"
       '';
