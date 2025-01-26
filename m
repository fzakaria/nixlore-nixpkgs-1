From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rutabaga_gfx: fix building with llvm
Date: Sun, 26 Jan 2025 06:03:12 +0000
Message-ID: <376889.patch.32cd540d8959@nixpkgs.nixlore.dev>
In-Reply-To: <376889@nixpkgs.nixlore.dev>
References: <376889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376889/commits/32cd540d89591b659ebaf7eb8763ede1afb9df71
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rutabaga_gfx/link-cxx.patch | 20 ++++++++++++++++++++
 pkgs/by-name/ru/rutabaga_gfx/package.nix    |  7 +++++++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/by-name/ru/rutabaga_gfx/link-cxx.patch

diff --git a/pkgs/by-name/ru/rutabaga_gfx/link-cxx.patch b/pkgs/by-name/ru/rutabaga_gfx/link-cxx.patch
new file mode 100644
index 000000000000..b4672ee10a29
--- /dev/null
+++ b/pkgs/by-name/ru/rutabaga_gfx/link-cxx.patch
@@ -0,0 +1,20 @@
+diff --git a/rutabaga_gfx/build.rs b/rutabaga_gfx/build.rs
+index bd5a9be96..d2244c4c6 100644
+--- a/rutabaga_gfx/build.rs
++++ b/rutabaga_gfx/build.rs
+@@ -194,9 +194,14 @@ fn gfxstream() -> Result<()> {
+             pkg_config::Config::new().probe("libdrm")?;
+         }
+ 
++        let mut use_clang = target_os.contains("macos");
++        if std::env::var("USE_CLANG").is_ok() {
++            use_clang = true;
++        }
++
+         // Need to link against libc++ or libstdc++.  Apple is clang-only, while by default other
+         // Unix platforms use libstdc++.
+-        if target_os.contains("macos") {
++        if use_clang {
+             println!("cargo:rustc-link-lib=dylib=c++");
+         } else if target_os.contains("linux") || target_os.contains("nto") {
+             println!("cargo:rustc-link-lib=dylib=stdc++");
diff --git a/pkgs/by-name/ru/rutabaga_gfx/package.nix b/pkgs/by-name/ru/rutabaga_gfx/package.nix
index 36592007c942..5a5c30b80fa2 100644
--- a/pkgs/by-name/ru/rutabaga_gfx/package.nix
+++ b/pkgs/by-name/ru/rutabaga_gfx/package.nix
@@ -40,8 +40,15 @@ stdenv.mkDerivation (finalAttrs: {
     })
     # Install the dylib on Darwin.
     ./darwin-install.patch
+    # Patch for libc++, drop in next update
+    # https://chromium.googlesource.com/crosvm/crosvm/+/8ae3c23b2e3899de33b973fc636909f1eb3dc98c
+    ./link-cxx.patch
   ];
 
+  env = lib.optionalAttrs stdenv.hostPlatform.useLLVM {
+    USE_CLANG = true;
+  };
+
   nativeBuildInputs = [
     cargo
     pkg-config
