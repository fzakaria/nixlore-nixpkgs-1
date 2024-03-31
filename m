From: "harris-chris" <harris-chris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: haskell.compiler.ghc<X><Y><Z> for GHC X.Y.Z (latest major versions)
Date: Sun, 31 Mar 2024 02:01:43 +0000
Message-ID: <300085.c2028527568@nixpkgs.nixlore.dev>
In-Reply-To: <300085@nixpkgs.nixlore.dev>
References: <300085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300085#issuecomment-2028527568
X-GitHub-Login: harris-chris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't realize that the nixpkgs search page isn't comprehensive, that's interesting. For the `nixpkgs` that I'm using, (23.11), I don't see that `haskell.compiler.ghc964` exists (see snippet below). It may be that it exists in some commits of `nixpkgs` but not anothers? If so then this relates to my other point, which is that relying on the user's `<nixpkgs>` is not perfectly robust - I nowadays use flakes almost exclusively and had my `<nixpkgs>` set to 21.05 or something quite ancient.
```
nix-repl> haskell.compiler.ghc964
error:
       … while evaluating the attribute 'compiler.ghc964'

         at /nix/store/j8han9cf3g8vba52yhiklaa6a500pcbv-source/pkgs/top-level/haskell-packages.nix:66:3:

           65|
           66|   compiler = {
             |   ^
           67|     ghc865Binary = callPackage ../development/compilers/ghc/8.6.5-binary.nix {

       error: attribute 'ghc964' missing

       at «string»:1:1:

            1| haskell.compiler.ghc964
             | ^
       Did you mean one of ghc924, ghc94, ghc944, ghc96 or ghc962?
```
