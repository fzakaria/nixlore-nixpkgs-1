From: "Lin Xianyi" <iynaix@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libplacebo: remove mpv vulkan shader fix
Date: Tue, 03 Jun 2025 02:37:34 +0000
Message-ID: <413458.patch.1f9d4d1ee6ff@nixpkgs.nixlore.dev>
In-Reply-To: <413458@nixpkgs.nixlore.dev>
References: <413458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413458/commits/1f9d4d1ee6ffcd0e562ca2d6528ecb453c560d4a
X-GitHub-Login: iynaix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libplacebo/package.nix | 12 ------------
 1 file changed, 12 deletions(-)

diff --git a/pkgs/by-name/li/libplacebo/package.nix b/pkgs/by-name/li/libplacebo/package.nix
index 23fd2f5878c3..b959f62574b9 100644
--- a/pkgs/by-name/li/libplacebo/package.nix
+++ b/pkgs/by-name/li/libplacebo/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitLab,
-  fetchpatch,
   meson,
   ninja,
   pkg-config,
@@ -32,17 +31,6 @@ stdenv.mkDerivation rec {
     hash = "sha256-ccoEFpp6tOFdrfMyE0JNKKMAdN4Q95tP7j7vzUj+lSQ=";
   };
 
-  patches = [
-    # Breaks mpv vulkan shaders:
-    #   https://code.videolan.org/videolan/libplacebo/-/issues/335
-    (fetchpatch {
-      name = "fix-shaders.patch";
-      url = "https://github.com/haasn/libplacebo/commit/4c6d99edee23284f93b07f0f045cd660327465eb.patch";
-      revert = true;
-      hash = "sha256-zoCgd9POlhFTEOzQmSHFZmJXgO8Zg/f9LtSTSQq5nUA=";
-    })
-  ];
-
   nativeBuildInputs = [
     meson
     ninja
