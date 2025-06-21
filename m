From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskell.packages.ghc94.stan: don't use directory-ospath-streaming
Date: Sat, 21 Jun 2025 11:49:47 +0000
Message-ID: <418716.patch.f105d662f963@nixpkgs.nixlore.dev>
In-Reply-To: <418716@nixpkgs.nixlore.dev>
References: <418716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418716/commits/f105d662f9636d9205aee3fdc8e6f0af07d97ed8
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reliance on the OsPath API of this package means that there's no
(easy?) install plan for GHC < 9.6. We only _need_ stan for GHC 9.4 HLS,
on lower versions it seems to be broken by independent issues.
---
 .../development/haskell-modules/configuration-ghc-9.4.x.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix
index 0cff894d00ec..35e610333d82 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix
@@ -139,6 +139,12 @@ self: super: {
     stylish-haskell
     ;
 
+  # directory-ospath-streaming requires the ospath API in core packages
+  # filepath, directory and unix.
+  stan = super.stan.override {
+    directory-ospath-streaming = null;
+  };
+
   # Packages which need compat library for GHC < 9.6
   inherit (lib.mapAttrs (_: addBuildDepends [ self.foldable1-classes-compat ]) super)
     indexed-traversable
