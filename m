From: "Zexin Yuan" <git@yzx9.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] opencolorio_1: unbreak on clang
Date: Fri, 02 May 2025 02:22:12 +0000
Message-ID: <403515.patch.5d82bbf23921@nixpkgs.nixlore.dev>
In-Reply-To: <403515@nixpkgs.nixlore.dev>
References: <403515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403515/commits/5d82bbf23921bbe10927d1d93b96cc96fc505ada
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/opencolorio/1.x.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/libraries/opencolorio/1.x.nix b/pkgs/development/libraries/opencolorio/1.x.nix
index 4ac41482037f..ba12a82ffaa7 100644
--- a/pkgs/development/libraries/opencolorio/1.x.nix
+++ b/pkgs/development/libraries/opencolorio/1.x.nix
@@ -57,6 +57,13 @@ stdenv.mkDerivation rec {
       stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64
     ) "-DCMAKE_OSX_ARCHITECTURES=arm64";
 
+  env = lib.optionalAttrs stdenv.cc.isClang {
+    # yaml-cpp uses std::auto_ptr and std::binary_function which has
+    # been disabled in clang with libcxx. These flags re-enables these
+    # features
+    NIX_CXXSTDLIB_COMPILE = "-D_LIBCPP_ENABLE_CXX17_REMOVED_AUTO_PTR=1 -D_LIBCPP_ENABLE_CXX17_REMOVED_UNARY_BINARY_FUNCTION=1";
+  };
+
   postInstall = ''
     moveToOutput bin "$bin"
     moveToOutput cmake "$dev"
