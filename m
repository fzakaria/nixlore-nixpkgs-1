From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] build-support/meson: set crt-static for rustc
Date: Wed, 14 May 2025 07:56:04 +0000
Message-ID: <406966.patch.695f528c2418@nixpkgs.nixlore.dev>
In-Reply-To: <406966@nixpkgs.nixlore.dev>
References: <406966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406966/commits/695f528c2418022081f2d6c7f9d538ee060740bb
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just like we do in the Cargo setup hook, to have musl/static builds
work properly we need to explicitly set whether we want static builds
or not.  Rust's built-in target definitions are inconsistent — some
musl architectures default to static, and others don't.

Unfortunately it doesn't seem to be valid to break this list onto
multiple lines.
---
 pkgs/build-support/lib/meson.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/lib/meson.nix b/pkgs/build-support/lib/meson.nix
index 501d4315fdff..76f458cdd9c8 100644
--- a/pkgs/build-support/lib/meson.nix
+++ b/pkgs/build-support/lib/meson.nix
@@ -27,7 +27,9 @@ let
 
     [binaries]
     llvm-config = 'llvm-config-native'
-    rust = ['rustc', '--target', '${stdenv.targetPlatform.rust.rustcTargetSpec}']
+    rust = ['rustc', '-C', 'target-feature=${
+      if stdenv.targetPlatform.isStatic then "+" else "-"
+    }crt-static', '--target', '${stdenv.targetPlatform.rust.rustcTargetSpec}']
     # Meson refuses to consider any CMake binary during cross compilation if it's
     # not explicitly specified here, in the cross file.
     # https://github.com/mesonbuild/meson/blob/0ed78cf6fa6d87c0738f67ae43525e661b50a8a2/mesonbuild/cmake/executor.py#L72
