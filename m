From: "Julius Michaelis" <gitter@liftm.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] rustc: wasi32: disable expecting self-contained linker, the nixpkgs derivation does not supply one
Date: Fri, 28 Jun 2024 13:54:18 +0000
Message-ID: <323161.patch.4cba6c3a5b56@nixpkgs.nixlore.dev>
In-Reply-To: <323161@nixpkgs.nixlore.dev>
References: <323161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323161/commits/4cba6c3a5b5657deb30c9cc71e05e7e224c86ad6
X-GitHub-Login: jcaesar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/rust/rustc.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/compilers/rust/rustc.nix b/pkgs/development/compilers/rust/rustc.nix
index a84698614e5c..5352e845d9ad 100644
--- a/pkgs/development/compilers/rust/rustc.nix
+++ b/pkgs/development/compilers/rust/rustc.nix
@@ -225,6 +225,10 @@ in stdenv.mkDerivation (finalAttrs: {
     substituteInPlace compiler/rustc_target/src/spec/*/*.rs \
       --replace-quiet '"rust-lld"' '"lld"'
 
+    # Figuring out when this should be False is a rustc FIXME. Nixpkgs needs it false.
+    substituteInPlace compiler/rustc_target/src/spec/targets/wasm32_wasi*.rs \
+      --replace LinkSelfContainedDefault::True LinkSelfContainedDefault::False
+
     ${optionalString (!withBundledLLVM) "rm -rf src/llvm"}
 
     # Useful debugging parameter
