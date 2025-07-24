From: "TeofilC" <TeofilC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC >= 9.6 TemplateHaskell doesn't work in pkgsStatic
Date: Thu, 24 Jul 2025 11:23:28 +0000
Message-ID: <275304.c3113084845@nixpkgs.nixlore.dev>
In-Reply-To: <275304@nixpkgs.nixlore.dev>
References: <275304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275304#issuecomment-3113084845
X-GitHub-Login: TeofilC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed you'd need something like https://gitlab.haskell.org/ghc/ghc/-/merge_requests/12400/diffs. It might be worth trying out applying as a patch in nixpkgs:
```
diff --git a/hadrian/src/Settings/Packages.hs b/hadrian/src/Settings/Packages.hs
index 5346545d937c..37ee2fdd6c88 100644
--- a/hadrian/src/Settings/Packages.hs
+++ b/hadrian/src/Settings/Packages.hs
@@ -151,10 +151,9 @@ packageArgs = do
           -- compiler comes with the same versions as the one we are building.
           --
             builder (Cabal Setup) ? cabalExtraDirs ffiIncludeDir ffiLibraryDir
-          , builder (Cabal Flags) ? ifM stage0
-              (andM [cross, bootCross] `cabalFlag` "internal-interpreter")
-              (arg "internal-interpreter")
-
+          , builder (Cabal Flags) ? mconcat
+             [ arg "internal-interpreter"
+             ]
           ]
 
         , package unix ? builder (Cabal Flags) ? arg "+os-string"
-- 
```
and see how that works.

I'll try to finish off my MR, merge it and get it backported soon.
