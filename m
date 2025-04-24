From: "Winter" <winter@winter.cafe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] rustc: remove references to build directory in binaries
Date: Thu, 24 Apr 2025 00:53:48 +0000
Message-ID: <401281.patch.9fb535843c65@nixpkgs.nixlore.dev>
In-Reply-To: <401281@nixpkgs.nixlore.dev>
References: <401281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401281/commits/9fb535843c65222fcde71b3d7bb2c7e7ed1f6710
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See previous commit for more info -- we just need to set the same option
here, as the rustc derivation doesn't use `cargoSetupHook`.
---
 pkgs/development/compilers/rust/rustc.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/compilers/rust/rustc.nix b/pkgs/development/compilers/rust/rustc.nix
index d8f25d52d850..15581e8f0e0d 100644
--- a/pkgs/development/compilers/rust/rustc.nix
+++ b/pkgs/development/compilers/rust/rustc.nix
@@ -344,6 +344,9 @@ stdenv.mkDerivation (finalAttrs: {
     directory = "vendor"
     EOF
   ''
+  + ''
+    export RUSTC_DEBUGINFO_MAP="''${NIX_BUILD_TOP:-/build}=/build"
+  ''
   + lib.optionalString (stdenv.hostPlatform.isFreeBSD) ''
     # lzma-sys bundles an old version of xz that doesn't build
     # on modern FreeBSD, use the system one instead
