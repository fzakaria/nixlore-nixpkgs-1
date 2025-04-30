From: "Jon Seager" <jon@sgrs.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] homepage-dashboard: 1.1.1 -> 1.2.0
Date: Wed, 30 Apr 2025 15:55:58 +0000
Message-ID: <403095.patch.0debc521784e@nixpkgs.nixlore.dev>
In-Reply-To: <403095@nixpkgs.nixlore.dev>
References: <403095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403095/commits/0debc521784e8f860c65e4362031b92a408a0a9a
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/ho/homepage-dashboard/package.nix |  6 +-
 .../prerender_cache_path.patch                | 63 +++++++++----------
 2 files changed, 31 insertions(+), 38 deletions(-)

diff --git a/pkgs/by-name/ho/homepage-dashboard/package.nix b/pkgs/by-name/ho/homepage-dashboard/package.nix
index f9f55510bfff..89643bad6a1b 100644
--- a/pkgs/by-name/ho/homepage-dashboard/package.nix
+++ b/pkgs/by-name/ho/homepage-dashboard/package.nix
@@ -29,13 +29,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "homepage-dashboard";
-  version = "1.1.1";
+  version = "1.2.0";
 
   src = fetchFromGitHub {
     owner = "gethomepage";
     repo = "homepage";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-gYFJ/coLQ/iBuMIF3+MaGfhA8J4S8TOi5sbd3ZaYeXU=";
+    hash = "sha256-B6hgQWAILfZNRFN4APX/3T2LcVj2FQPS/CAUdUA+drU=";
   };
 
   # This patch ensures that the cache implementation respects the env
@@ -51,7 +51,7 @@ stdenv.mkDerivation (finalAttrs: {
       src
       patches
       ;
-    hash = "sha256-qLRtkQjwHH0JK+u+fJnYfJDhZDEasAzprSY+cogNrNg=";
+    hash = "sha256-1WsiSG+dZVpd28bBjf3EYn95sxMCXsQPd27/otWW0nI=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/ho/homepage-dashboard/prerender_cache_path.patch b/pkgs/by-name/ho/homepage-dashboard/prerender_cache_path.patch
index 240e0000695f..0cb82e17f77b 100644
--- a/pkgs/by-name/ho/homepage-dashboard/prerender_cache_path.patch
+++ b/pkgs/by-name/ho/homepage-dashboard/prerender_cache_path.patch
@@ -1,29 +1,14 @@
-diff --git c/package.json i/package.json
-index 7f0fbdf7..3b5f5607 100644
---- c/package.json
-+++ i/package.json
-@@ -62,5 +62,10 @@
-   },
-   "optionalDependencies": {
-     "osx-temperature-sensor": "^1.0.8"
-+  },
-+  "pnpm": {
-+    "patchedDependencies": {
-+      "next": "patches/next.patch"
-+    }
-   }
- }
 diff --git c/patches/next.patch i/patches/next.patch
 new file mode 100644
-index 00000000..6280dbfa
+index 00000000..f4e808ed
 --- /dev/null
 +++ i/patches/next.patch
 @@ -0,0 +1,13 @@
 +diff --git a/dist/server/lib/incremental-cache/file-system-cache.js b/dist/server/lib/incremental-cache/file-system-cache.js
-+index ac711f168d85032d43cfa2b6872655d571596a7b..ee1f79868d38ae623b0599e8cc3b9e03697833e5 100644
++index cbf9f0ce142ecf2202ec957ccb5dffc7d176bed7..6a19329d33e471e9d49b4a80ccb712ab5b6f39a6 100644
 +--- a/dist/server/lib/incremental-cache/file-system-cache.js
 ++++ b/dist/server/lib/incremental-cache/file-system-cache.js
-+@@ -23,7 +23,7 @@ class FileSystemCache {
++@@ -24,7 +24,7 @@ class FileSystemCache {
 +     constructor(ctx){
 +         this.fs = ctx.fs;
 +         this.flushToDisk = ctx.flushToDisk;
@@ -33,7 +18,7 @@ index 00000000..6280dbfa
 +         this.debug = !!process.env.NEXT_PRIVATE_DEBUG_CACHE;
 +         if (ctx.maxMemoryCacheSize) {
 diff --git c/pnpm-lock.yaml i/pnpm-lock.yaml
-index 2848e239..3c0e760a 100644
+index 170e380e..a6b1df1b 100644
 --- c/pnpm-lock.yaml
 +++ i/pnpm-lock.yaml
 @@ -4,6 +4,11 @@ settings:
@@ -42,7 +27,7 @@ index 2848e239..3c0e760a 100644
  
 +patchedDependencies:
 +  next:
-+    hash: 2cf73b70a6661c14b83ebd01d193260f13fcc654e74e5658ffc191f538863a49
++    hash: 183a00d10b2d534fdac49f2a3fe0e99fac7e401361e53e91c29d6f548caea03f
 +    path: patches/next.patch
 +
  importers:
@@ -51,13 +36,13 @@ index 2848e239..3c0e760a 100644
 @@ -52,10 +57,10 @@ importers:
          version: 1.2.2
        next:
-         specifier: ^15.2.3
--        version: 15.2.3(react-dom@18.3.1(react@18.3.1))(react@18.3.1)
-+        version: 15.2.3(patch_hash=2cf73b70a6661c14b83ebd01d193260f13fcc654e74e5658ffc191f538863a49)(react-dom@18.3.1(react@18.3.1))(react@18.3.1)
+         specifier: ^15.2.4
+-        version: 15.2.4(react-dom@18.3.1(react@18.3.1))(react@18.3.1)
++        version: 15.2.4(patch_hash=183a00d10b2d534fdac49f2a3fe0e99fac7e401361e53e91c29d6f548caea03f)(react-dom@18.3.1(react@18.3.1))(react@18.3.1)
        next-i18next:
          specifier: ^12.1.0
--        version: 12.1.0(next@15.2.3(react-dom@18.3.1(react@18.3.1))(react@18.3.1))(react-dom@18.3.1(react@18.3.1))(react@18.3.1)
-+        version: 12.1.0(next@15.2.3(patch_hash=2cf73b70a6661c14b83ebd01d193260f13fcc654e74e5658ffc191f538863a49)(react-dom@18.3.1(react@18.3.1))(react@18.3.1))(react-dom@18.3.1(react@18.3.1))(react@18.3.1)
+-        version: 12.1.0(next@15.2.4(react-dom@18.3.1(react@18.3.1))(react@18.3.1))(react-dom@18.3.1(react@18.3.1))(react@18.3.1)
++        version: 12.1.0(next@15.2.4(patch_hash=183a00d10b2d534fdac49f2a3fe0e99fac7e401361e53e91c29d6f548caea03f)(react-dom@18.3.1(react@18.3.1))(react@18.3.1))(react-dom@18.3.1(react@18.3.1))(react@18.3.1)
        ping:
          specifier: ^0.4.4
          version: 0.4.4
@@ -72,7 +57,7 @@ index 2848e239..3c0e760a 100644
      devDependencies:
        '@tailwindcss/forms':
          specifier: ^0.5.10
-@@ -151,6 +152,10 @@ importers:
+@@ -154,6 +155,10 @@ importers:
        typescript:
          specifier: ^5.7.3
          version: 5.7.3
@@ -83,29 +68,37 @@ index 2848e239..3c0e760a 100644
  
  packages:
  
-@@ -4695,7 +4700,7 @@ snapshots:
+@@ -4905,7 +4910,7 @@ snapshots:
  
    natural-compare@1.4.0: {}
  
--  next-i18next@12.1.0(next@15.2.3(react-dom@18.3.1(react@18.3.1))(react@18.3.1))(react-dom@18.3.1(react@18.3.1))(react@18.3.1):
-+  next-i18next@12.1.0(next@15.2.3(patch_hash=2cf73b70a6661c14b83ebd01d193260f13fcc654e74e5658ffc191f538863a49)(react-dom@18.3.1(react@18.3.1))(react@18.3.1))(react-dom@18.3.1(react@18.3.1))(react@18.3.1):
+-  next-i18next@12.1.0(next@15.2.4(react-dom@18.3.1(react@18.3.1))(react@18.3.1))(react-dom@18.3.1(react@18.3.1))(react@18.3.1):
++  next-i18next@12.1.0(next@15.2.4(patch_hash=183a00d10b2d534fdac49f2a3fe0e99fac7e401361e53e91c29d6f548caea03f)(react-dom@18.3.1(react@18.3.1))(react@18.3.1))(react-dom@18.3.1(react@18.3.1))(react@18.3.1):
      dependencies:
        '@babel/runtime': 7.26.9
        '@types/hoist-non-react-statics': 3.3.6
-@@ -4703,14 +4708,14 @@ snapshots:
+@@ -4913,14 +4918,14 @@ snapshots:
        hoist-non-react-statics: 3.3.2
        i18next: 21.10.0
        i18next-fs-backend: 1.2.0
--      next: 15.2.3(react-dom@18.3.1(react@18.3.1))(react@18.3.1)
-+      next: 15.2.3(patch_hash=2cf73b70a6661c14b83ebd01d193260f13fcc654e74e5658ffc191f538863a49)(react-dom@18.3.1(react@18.3.1))(react@18.3.1)
+-      next: 15.2.4(react-dom@18.3.1(react@18.3.1))(react@18.3.1)
++      next: 15.2.4(patch_hash=183a00d10b2d534fdac49f2a3fe0e99fac7e401361e53e91c29d6f548caea03f)(react-dom@18.3.1(react@18.3.1))(react@18.3.1)
        react: 18.3.1
        react-i18next: 11.18.6(i18next@21.10.0)(react-dom@18.3.1(react@18.3.1))(react@18.3.1)
      transitivePeerDependencies:
        - react-dom
        - react-native
  
--  next@15.2.3(react-dom@18.3.1(react@18.3.1))(react@18.3.1):
-+  next@15.2.3(patch_hash=2cf73b70a6661c14b83ebd01d193260f13fcc654e74e5658ffc191f538863a49)(react-dom@18.3.1(react@18.3.1))(react@18.3.1):
+-  next@15.2.4(react-dom@18.3.1(react@18.3.1))(react@18.3.1):
++  next@15.2.4(patch_hash=183a00d10b2d534fdac49f2a3fe0e99fac7e401361e53e91c29d6f548caea03f)(react-dom@18.3.1(react@18.3.1))(react@18.3.1):
      dependencies:
-       '@next/env': 15.2.3
+       '@next/env': 15.2.4
        '@swc/counter': 0.1.3
+diff --git c/pnpm-workspace.yaml i/pnpm-workspace.yaml
+new file mode 100644
+index 00000000..fc500af5
+--- /dev/null
++++ i/pnpm-workspace.yaml
+@@ -0,0 +1,2 @@
++patchedDependencies:
++  next: patches/next.patch
