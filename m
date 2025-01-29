From: "Angelo Bulfone" <boomshroom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] limine: Fix build
Date: Wed, 29 Jan 2025 07:01:46 +0000
Message-ID: <377696.patch.66e76afcd011@nixpkgs.nixlore.dev>
In-Reply-To: <377696@nixpkgs.nixlore.dev>
References: <377696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377696/commits/66e76afcd01170d7741314fe1ec228fdfa464939
X-GitHub-Login: boomshroom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resolves #377469 by compiling the freestanding part with an
unwrapped compiler. This compiler is required to be the default
directly in the `PATH`. However a *wrapped* compiler is *also*
required, but can be passed by a `CC` environment variable.

Includes change to clang path from lzcnt.
---
 pkgs/by-name/li/limine/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/limine/package.nix b/pkgs/by-name/li/limine/package.nix
index 978d346e2b2d..a8fa1403f3de 100644
--- a/pkgs/by-name/li/limine/package.nix
+++ b/pkgs/by-name/li/limine/package.nix
@@ -47,7 +47,13 @@ let
     ++ lib.optionals pxeSupport [ "--enable-bios-pxe" ]
     ++ lib.concatMap uefiFlags (
       if targets == [ ] then [ stdenv.hostPlatform.parsed.cpu.name ] else targets
-    );
+    )
+    ++ [
+      "TOOLCHAIN_FOR_TARGET=llvm"
+      # `clang` on `PATH` has to be unwrapped, but *a* wrapped clang
+      # still needs to be available
+      "CC=${lib.getExe stdenv.cc}"
+    ];
 in
 
 assert lib.assertMsg (!(biosSupport && !hasI686)) "BIOS builds are possible only for x86";
@@ -76,6 +82,7 @@ stdenv.mkDerivation {
 
   nativeBuildInputs =
     [
+      llvmPackages.clang-unwrapped
       llvmPackages.libllvm
       llvmPackages.lld
     ]
