From: "fliiiix" <fliiiix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: haskellPackages.unordered-containers checks are freezing
Date: Fri, 01 Nov 2024 10:08:55 +0000
Message-ID: <349053.c2451633192@nixpkgs.nixlore.dev>
In-Reply-To: <349053@nixpkgs.nixlore.dev>
References: <349053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349053#issuecomment-2451633192
X-GitHub-Login: fliiiix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to patch the overflow mention in the upstream issue and got the tests passing with that on 64bit but adding the patch to nix and building it 32bit did not a lot still hangs.

Full disclaimer im not a haskell program nor do i fully understand how the haskell stuff is packaged in nix.
```
From 4612dc3147b6f2da3fa76927b04acf78f02f811f Mon Sep 17 00:00:00 2001
From: fliiiix <hi@l33t.name>
Date: Wed, 30 Oct 2024 09:08:08 +0100
Subject: [PATCH] wip: fix haskel

---
 .../haskell-modules/configuration-common.nix        |  2 ++
 .../haskell-modules/hackage-packages.nix            |  2 ++
 .../patches/unordered-containers-overflow.patch     | 13 +++++++++++++
 3 files changed, 17 insertions(+)
 create mode 100644 pkgs/development/haskell-modules/patches/unordered-containers-overflow.patch

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index ac803a879211..b267faaf31f3 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1382,6 +1382,8 @@ self: super: {
   # Fix build with attr-2.4.48 (see #53716)
   xattr = appendPatch ./patches/xattr-fix-build.patch super.xattr;
 
+  unordered-containers = appendPatch ./patches/unordered-containers-overflow.patch super.unordered-containers;
+
   esqueleto =
     overrideCabal
       (drv: {
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 8439316bbc99..77eb7ba2ccd3 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -322110,6 +322110,8 @@ self: {
        ];
        description = "Efficient hashing-based container types";
        license = lib.licenses.bsd3;
+       #TODO
+       #doCheck = false;
      }) {};
 
   "unordered-containers-rematch" = callPackage
diff --git a/pkgs/development/haskell-modules/patches/unordered-containers-overflow.patch b/pkgs/development/haskell-modules/patches/unordered-containers-overflow.patch
new file mode 100644
index 000000000000..fbc43eb40469
--- /dev/null
+++ b/pkgs/development/haskell-modules/patches/unordered-containers-overflow.patch
@@ -0,0 +1,13 @@
+Index: unordered-containers/tests/Util/Key.hs
+===================================================================
+--- unordered-containers.orig/tests/Util/Key.hs
++++ unordered-containers/tests/Util/Key.hs
+@@ -56,7 +56,7 @@ moreCollisions :: Int -> Int
+ moreCollisions w = fromIntegral (w .&. mask)
+ 
+ mask :: Int
+-mask = sum [bit n | n <- [0, 3, 8, 14, 61]]
++mask = sum [bit n | n <- [0, 3, 8, 14, 31]]
+ 
+ keyToInt :: Key -> Int
+ keyToInt (K h x) = h * fromEnum x
-- 
2.34.1

```
