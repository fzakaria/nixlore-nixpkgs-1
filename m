From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] haskellPackages.psqueues: remove patch
Date: Sat, 08 Feb 2025 18:31:03 +0000
Message-ID: <380422.patch.58624cea01ef@nixpkgs.nixlore.dev>
In-Reply-To: <380422@nixpkgs.nixlore.dev>
References: <380422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380422/commits/58624cea01ef64ba3cd8c7e35d1afd5fc1869808
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-common.nix           | 10 ----------
 1 file changed, 10 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 21cde3d13e6a..1597491d2ca2 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2667,16 +2667,6 @@ self: super: {
   ghc-source-gen = doJailbreak super.ghc-source-gen;
   ghc-source-gen_0_4_5_0 = doJailbreak super.ghc-source-gen_0_4_5_0;
 
-  psqueues = lib.pipe super.psqueues [
-    (overrideCabal { editedCabalFile = null; revision = null; } )
-    (appendPatch
-      # https://github.com/jaspervdj/psqueues/pull/59
-      (pkgs.fetchpatch {
-        url = "https://github.com/jaspervdj/psqueues/commit/281e458a3aa69b1cfc97f32e39eee0bee3035b3f.patch";
-        hash = "sha256-dcL2QShMMaiENhdGsLiVYTuorNb20NSBTHsGBM04ULw=";
-      }))
-    ];
-
   # Support tasty-quickcheck 0.11: https://github.com/Bodigrim/mod/pull/26
   mod = appendPatch (fetchpatch {
     url = "https://github.com/Bodigrim/mod/commit/30596fb9d85b69ec23ecb05ef9a7c91d67901cfd.patch";
