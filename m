From: "Seth Flynn" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] rustc: unbreak with LLVM and musl
Date: Wed, 05 Feb 2025 14:44:57 +0000
Message-ID: <379632.patch.8f74c00cf555@nixpkgs.nixlore.dev>
In-Reply-To: <379632@nixpkgs.nixlore.dev>
References: <379632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379632/commits/8f74c00cf555def53ebb81061975abc330d359d5
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/rust/rustc.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/rust/rustc.nix b/pkgs/development/compilers/rust/rustc.nix
index 74ad685cfb43..4cf58de10f09 100644
--- a/pkgs/development/compilers/rust/rustc.nix
+++ b/pkgs/development/compilers/rust/rustc.nix
@@ -421,10 +421,13 @@ stdenv.mkDerivation (finalAttrs: {
     # If rustc can't target a platform, we also can't build rustc for
     # that platform.
     badPlatforms = rustc.badTargetPlatforms;
-    # Builds, but can't actually compile anything
+    # `-gnu` ABI targets do not support partial GNU userlands like `pkgsLLVM`, only `-musl` ABI targets do
+    # https://github.com/rust-lang/rust/issues/119504#issuecomment-1873544519
+    #
+    # It *can* still build, but it won't actually compile anything
     # https://github.com/NixOS/nixpkgs/issues/311930
     # https://github.com/rust-lang/rust/issues/55120
     # https://github.com/rust-lang/rust/issues/82521
-    broken = stdenv.targetPlatform.useLLVM;
+    broken = stdenv.targetPlatform.useLLVM && stdenv.targetPlatform.libc != "musl";
   };
 })
