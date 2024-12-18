From: "Sergei Zimmerman" <145775305+xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dwarfs: 0.9.10 -> 0.10.2
Date: Wed, 18 Dec 2024 13:44:30 +0000
Message-ID: <366161.patch.a1b39dc76998@nixpkgs.nixlore.dev>
In-Reply-To: <366161@nixpkgs.nixlore.dev>
References: <366161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366161/commits/a1b39dc769985a01868dd31ff4892eee449a0e15
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dw/dwarfs/package.nix | 27 ++++++++++++---------------
 1 file changed, 12 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/dw/dwarfs/package.nix b/pkgs/by-name/dw/dwarfs/package.nix
index 91174d41d7ad..934a54a5cd9b 100644
--- a/pkgs/by-name/dw/dwarfs/package.nix
+++ b/pkgs/by-name/dw/dwarfs/package.nix
@@ -25,16 +25,21 @@
   xxHash,
   utf8cpp,
   zstd,
+  parallel-hashmap,
+  nlohmann_json,
+  libdwarf,
 }:
+
 stdenv.mkDerivation (finalAttrs: {
   pname = "dwarfs";
-  version = "0.9.10";
+  version = "0.10.2";
+
   src = fetchFromGitHub {
     owner = "mhx";
     repo = "dwarfs";
-    rev = "refs/tags/v${finalAttrs.version}";
+    tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-uyYNs+fDV5BfQwfX9Wi3BwiKjSDQHAKRJ1+UvS/fHoE=";
+    hash = "sha256-wQ+6jSf/RWAI7cSRMb1zG09kOiyMM5xiy8yS6tl1ybI=";
   };
 
   cmakeFlags = [
@@ -43,18 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
     # Needs to be set so `dwarfs` does not try to download `gtest`; it is not
     # a submodule, see: https://github.com/mhx/dwarfs/issues/188#issuecomment-1907657083
     "-DPREFER_SYSTEM_GTEST=ON"
-
-    # These should no longer be necessary with a version > 0.9.10:
-    # * https://github.com/mhx/dwarfs/commit/593b22a8a90eb66c0898ae06f097f32f4bf3dfd4
-    # * https://github.com/mhx/dwarfs/commit/6e9608b2b01be13e41e6b728aae537c14c00ad82
-    # * https://github.com/mhx/dwarfs/commit/ce4bee1ad63c666da57d2cdae9fd65214d8dab7f
-    "-DPREFER_SYSTEM_LIBFMT=ON"
-    "-DPREFER_SYSTEM_ZSTD=ON"
-    "-DPREFER_SYSTEM_XXHASH=ON"
-
-    # may be added under an option in the future
-    # "-DWITH_LEGACY_FUSE=ON"
-
+    "-DWITH_LEGACY_FUSE=ON"
     "-DWITH_TESTS=ON"
   ];
 
@@ -70,6 +64,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     # dwarfs
+    parallel-hashmap
+    nlohmann_json
     boost
     flac # optional; allows automatic audio compression
     fmt
@@ -87,6 +83,7 @@ stdenv.mkDerivation (finalAttrs: {
     libevent
     libunwind
     openssl
+    libdwarf # DWARFS_STACKTRACE_ENABLED relies on FOLLY_USE_SYMBOLIZER, which needs FOLLY_HAVE_DWARF
   ];
 
   doCheck = true;
