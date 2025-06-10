From: "janvogt" <janvogt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell.packages.*.ghcWithPackages: broken on macOS
Date: Tue, 10 Jun 2025 15:52:58 +0000
Message-ID: <415436.c2959800908@nixpkgs.nixlore.dev>
In-Reply-To: <415436@nixpkgs.nixlore.dev>
References: <415436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/415436#issuecomment-2959800908
X-GitHub-Login: janvogt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the summary @wolfgangwalther.

> I think what was missing in those tests: The bootLib special handling introduced in https://github.com/NixOS/nixpkgs/pull/224542 was still happening. Removing that, might lead to different results.

Indeed, removing the [lines added in #224542](https://github.com/NixOS/nixpkgs/blob/50015e7b86465fd5bd10d79ffe9567b4483d6279/pkgs/development/haskell-modules/with-packages-wrapper.nix#L157-L160) gets us:
```
bash-5.2$ ghc --interactive
GHCi, version 9.8.4: https://www.haskell.org/ghc/  :? for help

<no location info>: warning: [-Wmissed-extra-shared-lib]
    dlopen(libHSghc-prim-0.11.0-106b.dylib, 0x0005): tried: 'libHSghc-prim-0.11.0-106b.dylib' (no such file), '/System/Volumes/Preboot/Cryptexes/OSlibHSghc-prim-0.11.0-106b.dylib' (no such file), '/nix/store/q2nn3dq8nyxaqngmy2s9klb2qiyzfxfx-ghc-9.8.4/lib/ghc-9.8.4/lib/aarch64-osx-ghc-9.8.4/libHSghc-prim-0.11.0-106b.dylib' (no such file), '/nix/store/q2nn3dq8nyxaqngmy2s9klb2qiyzfxfx-ghc-9.8.4/lib/ghc-9.8.4/bin/../lib/aarch64-osx-ghc-9.8.4/libHSghc-prim-0.11.0-106b.dylib' (no such file), '$ORIGIN/../../../lib/aarch64-osx-ghc-9.8.4/libHSghc-prim-0.11.0-106b.dylib' (no such file), '/usr/lib/libHSghc-prim-0.11.0-106b.dylib' (no such file, not in dyld cache), 'libHSghc-prim-0.11.0-106b.dylib' (no such file), '/usr/local/lib/libHSghc-prim-0.11.0-106b.dylib' (no such file), '/usr/lib/libHSghc-prim-0.11.0-106b.dylib' (no such file, not in dyld cache)
    It's OK if you don't want to use symbols from it directly.
    (the package DLL is loaded by the system linker
     which manages dependencies by itself).
ghci> :q
Leaving GHCi.
bash-5.2$ 
```
When only removing the [no-op lines](https://github.com/NixOS/nixpkgs/blob/50015e7b86465fd5bd10d79ffe9567b4483d6279/pkgs/development/haskell-modules/with-packages-wrapper.nix#L162-L164) as we did in [our comment](https://github.com/NixOS/nixpkgs/pull/414242#issuecomment-2954056352), I was not able to reproduce such a warning for neither boot nor non-boot libraries:
```
bash-5.2$ ghc --interactive
GHCi, version 9.8.4: https://www.haskell.org/ghc/  :? for help
ghci> import Lens.Micro
ghci> :q
Leaving GHCi.
bash-5.2$ cat Main.hs 
import Lens.Micro

main :: IO ()
main = do
  putStrLn $ ("One", "Two") ^. _2
bash-5.2$ ghc --interactive Main.hs
GHCi, version 9.8.4: https://www.haskell.org/ghc/  :? for help
Ok, one module loaded.
ghci> import Lens.Micro
ghci> (1, 2) ^. _2
2
ghci> :q
Leaving GHCi.
bash-5.2$ 
```
I am happy to run other tests on `aarch64-darwin` to find the correct solution.
