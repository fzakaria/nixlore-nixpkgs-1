From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/34] cargo-generate: use `gitSetupHook`
Date: Tue, 13 May 2025 06:13:53 +0000
Message-ID: <406679.patch.f2e2421a00c5@nixpkgs.nixlore.dev>
In-Reply-To: <406679@nixpkgs.nixlore.dev>
References: <406679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406679/commits/f2e2421a00c5af662ee0fbc142eee88984835953
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-generate/package.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-generate/package.nix b/pkgs/by-name/ca/cargo-generate/package.nix
index 668174e7aede..374b2be4f40c 100644
--- a/pkgs/by-name/ca/cargo-generate/package.nix
+++ b/pkgs/by-name/ca/cargo-generate/package.nix
@@ -8,6 +8,7 @@
   openssl,
   stdenv,
   gitMinimal,
+  gitSetupHook,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -40,15 +41,16 @@ rustPlatform.buildRustPackage rec {
     openssl
   ];
 
-  nativeCheckInputs = [ gitMinimal ];
+  nativeCheckInputs = [
+    gitMinimal
+    gitSetupHook
+  ];
 
   # disable vendored libgit2 and openssl
   buildNoDefaultFeatures = true;
 
   preCheck = ''
-    export HOME=$(mktemp -d) USER=nixbld
-    git config --global user.name Nixbld
-    git config --global user.email nixbld@localhost.localnet
+    export USER=nixbld
   '';
 
   # Exclude some tests that don't work in sandbox:
