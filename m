From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 061/100] haskell.packages.ghc9102.servant-client: fix for text >= 2.1.2
Date: Sun, 01 Jun 2025 21:38:35 +0000
Message-ID: <413046.patch.4081597cf1cd@nixpkgs.nixlore.dev>
In-Reply-To: <413046@nixpkgs.nixlore.dev>
References: <413046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413046/commits/4081597cf1cda5654a1dd7203bd397fc7bc7479d
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue presents itself in README.lhs which normally is a symlink to
README.md. Upstream has a patch fixing the issue, but we need to
additionally deal with the fact that the Hackage tarball doesn't
preserve the symlink, of course.
---
 .../haskell-modules/configuration-common.nix  | 25 +++++++++++++++++++
 1 file changed, 25 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index d2adf2e7b9a2..3ff89fc9de8d 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1518,6 +1518,31 @@ with haskellLib;
     })
   ] super.servant-routes;
 
+  # Fix test suite with text >= 2.1.2
+  servant-client =
+    appendPatches
+      [
+        (pkgs.fetchpatch {
+          name = "servant-client-text-2.1.2.patch";
+          url = "https://github.com/haskell-servant/servant/commit/9cda0cfb356a01ad402ee949e0b0d5c0494eace2.patch";
+          sha256 = "19vpn7h108wra9b84r642zxg0mii66rq4vjbqhi7ackkdb0mx9yn";
+          relative = "servant-client";
+          # patch to servant-client.cabal doesn't apply on 0.20.2
+          includes = [ "README.md" ];
+        })
+      ]
+      (
+        overrideCabal (drv: {
+          postPatch =
+            super.postPatch or ""
+            + ''
+              # Restore the symlink (to the file we patch) which becomes a regular file
+              # in the hackage tarball
+              ln -sf README.md README.lhs
+            '';
+        }) super.servant-client
+      );
+
   # it wants to build a statically linked binary by default
   hledger-flow = overrideCabal (drv: {
     postPatch =
