From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rustPlatform.buildRustPackage: merge custom platforms
Date: Sun, 09 Jun 2024 15:44:36 +0000
Message-ID: <318558.patch.7f4902261f60@nixpkgs.nixlore.dev>
In-Reply-To: <318558@nixpkgs.nixlore.dev>
References: <318558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318558/commits/7f4902261f60b035e9d647c329c847f9dab23b5f
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should constrain the set of supported platforms to the platforms
supported by the compiler.  Otherwise we run into the unfortunate
situation where setting meta.platforms in a Rust package to
platforms.unix or platforms.linux will reintroduce CPU architectures
unsupported by the compiler.
---
 .../rust/build-rust-package/default.nix       | 31 ++++++++++---------
 1 file changed, 17 insertions(+), 14 deletions(-)

diff --git a/pkgs/build-support/rust/build-rust-package/default.nix b/pkgs/build-support/rust/build-rust-package/default.nix
index 36e0408cc198..9044aa99a597 100644
--- a/pkgs/build-support/rust/build-rust-package/default.nix
+++ b/pkgs/build-support/rust/build-rust-package/default.nix
@@ -150,21 +150,24 @@ stdenv.mkDerivation ((removeAttrs args [ "depsExtraArgs" "cargoUpdateHook" "carg
 
   strictDeps = true;
 
-  meta = {
-    # default to Rust's platforms
-    platforms = rustc.meta.platforms ++ [
-      # Platforms without host tools from
-      # https://doc.rust-lang.org/nightly/rustc/platform-support.html
-      "armv7a-darwin"
-      "armv5tel-linux" "armv7a-linux" "m68k-linux" "mips-linux"
-      "mips64-linux" "mipsel-linux" "mips64el-linux" "riscv32-linux"
-      "armv6l-netbsd" "mipsel-netbsd" "riscv64-netbsd"
-      "x86_64-redox"
-      "wasm32-wasi"
-    ];
-    badPlatforms = [
+  meta = meta // {
+    badPlatforms = meta.badPlatforms or [] ++ [
       # Rust is currently unable to target the n32 ABI
       lib.systems.inspect.patterns.isMips64n32
     ];
-  } // meta;
+  } // lib.optionalAttrs (rustc.meta ? platforms) {
+    # default to Rust's platforms
+    platforms = lib.intersectLists
+      meta.platforms or lib.platforms.all
+      (rustc.meta.platforms ++ [
+        # Platforms without host tools from
+        # https://doc.rust-lang.org/nightly/rustc/platform-support.html
+        "armv7a-darwin"
+        "armv5tel-linux" "armv7a-linux" "m68k-linux" "mips-linux"
+        "mips64-linux" "mipsel-linux" "mips64el-linux" "riscv32-linux"
+        "armv6l-netbsd" "mipsel-netbsd" "riscv64-netbsd"
+        "x86_64-redox"
+        "wasm32-wasi"
+      ]);
+  };
 })
