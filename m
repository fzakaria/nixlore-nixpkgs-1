From: "Alexandre Esteves" <alexfmpe@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.some: build on ghc < 9.8
Date: Fri, 14 Feb 2025 23:01:44 +0000
Message-ID: <382159.patch.a0bded86ee67@nixpkgs.nixlore.dev>
In-Reply-To: <382159@nixpkgs.nixlore.dev>
References: <382159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382159/commits/a0bded86ee67400de2277d2254b93be452600d48
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 5ee0358ab4b8..62640a588802 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2740,6 +2740,11 @@ self: super: {
     })
   ] super.hailgun;
 
+  some =
+    if lib.versionAtLeast pkgs.haskell.packages.ghc96.ghc.version self.ghc.version
+    then addBuildDepend self.base-orphans super.some
+    else super.some;
+
   # opencascade-hs requires the include path configuring relative to the
   # opencascade subdirectory in include.
   opencascade-hs = appendConfigureFlags [
