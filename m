From: "sellout" <sellout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] haskellPackages: Stackage LTS 22 -> 23; ghc: 9.6.6 -> 9.8.4
Date: Sun, 09 Mar 2025 16:23:02 +0000
Message-ID: <371032.c2708944457@nixpkgs.nixlore.dev>
In-Reply-To: <371032@nixpkgs.nixlore.dev>
References: <371032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371032#issuecomment-2708944457
X-GitHub-Login: sellout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mpscholten
> I think you can do a rebuild like this (but haven't tested it):
> 
> ```shell
> cd nixpkgs # assuming we are on this haskell-updates branch
> ./maintainers/scripts/haskell/update-hackage.sh
> ./maintainers/scripts/haskell/regenerate-hackage-packages.sh
> nix build .#haskellPackages.yaya-hedgehog
> ```

Yep, this worked perfectly! I had tried some similar incantation, but apparently not quite right. I’ll probably add this to the Hackage-publishing part of my CI process.

These lines can also be removed from pkgs/development/haskell-modules/configuration-nix.nix:
```nix
  # Avoid infitite recursion with yaya.
  yaya-hedgehog = super.yaya-hedgehog.override { yaya = dontCheck self.yaya; };
```
The cyclic dependency between Yaya packages was removed years ago.

I can put up a PR to do that. (#388573)
