From: "Reno Dakota" <paparodeo@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rustc: use unwrapped clang for wasm-unknown-unknown
Date: Thu, 07 Nov 2024 23:29:13 +0000
Message-ID: <354353.patch.49ad2e5717bd@nixpkgs.nixlore.dev>
In-Reply-To: <354353@nixpkgs.nixlore.dev>
References: <354353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354353/commits/49ad2e5717bd68bdc77b8fdd7a736b54aea71493
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/rust/rustc.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/compilers/rust/rustc.nix b/pkgs/development/compilers/rust/rustc.nix
index 0e999407c9d0..4dde9e5d83f1 100644
--- a/pkgs/development/compilers/rust/rustc.nix
+++ b/pkgs/development/compilers/rust/rustc.nix
@@ -155,6 +155,10 @@ in stdenv.mkDerivation (finalAttrs: {
     "${setBuild}.llvm-config=${llvmSharedForBuild.dev}/bin/llvm-config"
     "${setHost}.llvm-config=${llvmSharedForHost.dev}/bin/llvm-config"
     "${setTarget}.llvm-config=${llvmSharedForTarget.dev}/bin/llvm-config"
+  ] ++ optionals (!fastCross) [
+    "--set=target.wasm32-unknown-unknown.cc=${lib.getExe' stdenv.cc.cc "clang"}"
+    "--set=target.wasm32-unknown-unknown.linker=${lib.getExe' stdenv.cc.cc "clang"}"
+    "--set=target.wasm32-unknown-unknown.cxx=${lib.getExe' stdenv.cc.cc "clang++"}"
   ] ++ optionals fastCross [
     # Since fastCross only builds std, it doesn't make sense (and
     # doesn't work) to build a linker.
