From: "aucub" <78630225+aucub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dwarfs: 0.9.10 -> 0.10.2
Date: Wed, 18 Dec 2024 13:44:56 +0000
Message-ID: <366162.patch.657889d22a20@nixpkgs.nixlore.dev>
In-Reply-To: <366162@nixpkgs.nixlore.dev>
References: <366162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366162/commits/657889d22a209f650bccbd43c6113f8cd6b8a0e1
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dw/dwarfs/package.nix | 24 +++++++++++-------------
 1 file changed, 11 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/dw/dwarfs/package.nix b/pkgs/by-name/dw/dwarfs/package.nix
index 91174d41d7ad..c1c02841049d 100644
--- a/pkgs/by-name/dw/dwarfs/package.nix
+++ b/pkgs/by-name/dw/dwarfs/package.nix
@@ -25,16 +25,19 @@
   xxHash,
   utf8cpp,
   zstd,
+  parallel-hashmap,
+  nlohmann_json,
 }:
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
@@ -44,16 +47,9 @@ stdenv.mkDerivation (finalAttrs: {
     # a submodule, see: https://github.com/mhx/dwarfs/issues/188#issuecomment-1907657083
     "-DPREFER_SYSTEM_GTEST=ON"
 
-    # These should no longer be necessary with a version > 0.9.10:
-    # * https://github.com/mhx/dwarfs/commit/593b22a8a90eb66c0898ae06f097f32f4bf3dfd4
-    # * https://github.com/mhx/dwarfs/commit/6e9608b2b01be13e41e6b728aae537c14c00ad82
-    # * https://github.com/mhx/dwarfs/commit/ce4bee1ad63c666da57d2cdae9fd65214d8dab7f
-    "-DPREFER_SYSTEM_LIBFMT=ON"
-    "-DPREFER_SYSTEM_ZSTD=ON"
-    "-DPREFER_SYSTEM_XXHASH=ON"
+    "-DWITH_LEGACY_FUSE=ON"
 
-    # may be added under an option in the future
-    # "-DWITH_LEGACY_FUSE=ON"
+    "-DENABLE_STACKTRACE=OFF"
 
     "-DWITH_TESTS=ON"
   ];
@@ -80,6 +76,8 @@ stdenv.mkDerivation (finalAttrs: {
     xxHash
     utf8cpp
     zstd
+    parallel-hashmap
+    nlohmann_json
 
     # folly
     double-conversion
@@ -115,7 +113,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/mhx/dwarfs";
     changelog = "https://github.com/mhx/dwarfs/blob/v${finalAttrs.version}/CHANGES.md";
     license = lib.licenses.gpl3Plus;
-    maintainers = [ lib.maintainers.luftmensch-luftmensch ];
+    maintainers = with lib.maintainers; [ luftmensch-luftmensch ];
     platforms = lib.platforms.linux;
   };
 })
