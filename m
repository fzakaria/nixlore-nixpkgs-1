From: "tnias" <tnias@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hyperscan: replace with `vectorscan`
Date: Sun, 26 Apr 2026 20:11:22 +0000
Message-ID: <310772.c4322900904@nixpkgs.nixlore.dev>
In-Reply-To: <310772@nixpkgs.nixlore.dev>
References: <310772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/310772#issuecomment-4322900904
X-GitHub-Login: tnias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One way to make it detect pcre source is to unpack it in `${PROJECT_SOURCE_DIR}/pcre` directory. ([cmake/pcre.cmake:9](https://github.com/VectorCamp/vectorscan/blob/5b9c4e5678fb4e5669ec7f436ff84e5e88b4e84b/cmake/pcre.cmake#L9))

WIP diff to unpack pcre.src to `${PROJECT_SOURCE_DIR}/pcre`
```diff
diff --git a/pkgs/by-name/ve/vectorscan/package.nix b/pkgs/by-name/ve/vectorscan/package.nix
index 1e8beb5fef6d..f55728d816fd 100644
--- a/pkgs/by-name/ve/vectorscan/package.nix
+++ b/pkgs/by-name/ve/vectorscan/package.nix
@@ -10,7 +10,7 @@
   boost,
   sqlite,
   pcre,
-  enableShared ? !stdenv.hostPlatform.isStatic,
+  enableShared ? false,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -24,6 +24,12 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-P/3qmgVZ9OLfJGfxsKJ6CIuaKuuhs1nJt4Vjf1joQDc=";
   };
 
+  # TOOD: make conditional
+  postUnpack = ''
+    mkdir source/pcre
+    tar xf ${pcre.src} --strip-components=1 -C source/pcre
+  '';
+
   postPatch = ''
     sed -i '/examples/d' CMakeLists.txt
     substituteInPlace libhs.pc.in \
```
```
vectorscan> -- Performing Test CXX_NON_NULL
vectorscan> -- Performing Test CXX_NON_NULL - Success
vectorscan> -- Performing Test CXX_WEAK_VTABLES
vectorscan> -- Performing Test CXX_WEAK_VTABLES - Failed
vectorscan> -- Performing Test CXX_MISSING_DECLARATIONS
vectorscan> -- Performing Test CXX_MISSING_DECLARATIONS - Success
vectorscan> -- Performing Test CXX_UNUSED_LOCAL_TYPEDEFS
vectorscan> -- Performing Test CXX_UNUSED_LOCAL_TYPEDEFS - Success
vectorscan> -- Performing Test CXX_WUNUSED_VARIABLE
vectorscan> -- Performing Test CXX_WUNUSED_VARIABLE - Success
vectorscan> -- Performing Test CC_STRINGOP_OVERFLOW
vectorscan> -- Performing Test CC_STRINGOP_OVERFLOW - Success
vectorscan> -- Performing Test CXX_STRINGOP_OVERFLOW
vectorscan> -- Performing Test CXX_STRINGOP_OVERFLOW - Success
vectorscan> -- Performing Test CORRECT_PCRE_VERSION
vectorscan> -- Performing Test CORRECT_PCRE_VERSION - Success
vectorscan> -- PCRE version 8.41 or above - building from source.
vectorscan> CMake Error at pcre/CMakeLists.txt:79 (CMAKE_MINIMUM_REQUIRED):
vectorscan>   Compatibility with CMake < 3.5 has been removed from CMake.
vectorscan>   Update the VERSION argument <min> value.  Or, use the <min>...<max> syntax
vectorscan>   to tell CMake that the project requires at least <min> but has been updated
vectorscan>   to work with policies introduced by <max> or earlier.
vectorscan>   Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.
```
pcre/CMakeLists.txt:79 contains: `CMAKE_MINIMUM_REQUIRED(VERSION 2.8.5)`

In nixpkgs we build pcre with autotools. Vectorscan tries to build it via cmake, which seems to be too old for our cmake.

(That's what I found out so far. But I should go to bed now.)
