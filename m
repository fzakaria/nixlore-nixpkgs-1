From: "slotThe" <slotThe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.kmonad: unbreak
Date: Tue, 02 Apr 2024 18:50:25 +0000
Message-ID: <300746.c2032814663@nixpkgs.nixlore.dev>
In-Reply-To: <300746@nixpkgs.nixlore.dev>
References: <300746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300746#issuecomment-2032814663
X-GitHub-Login: slotThe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Yes. I know it's not best practice to upload executables to Hackage, but I wasn't the one to do it and at this point I'm just maintaining :)
>
> No, I don’t think any such rule exists. I’d say it depends on the circumstances. I really did not mean to imply any critique with my statement.

Don't worry, no offense taken! I just heard this sentiment within the community a few times (even if there is no actual rule against it); nevermind then.

> Compare, e.g.
>
> https://github.com/NixOS/nixpkgs/blob/a8dd632c26cb4c9738e6773661c7ef4d41bc56d1/pkgs/development/haskell-modules/configuration-nix.nix#L401
>
> together with
>
> https://github.com/NixOS/nixpkgs/blob/a8dd632c26cb4c9738e6773661c7ef4d41bc56d1/pkgs/top-level/all-packages.nix#L13021
>
> This way users can install `pkgs.shellify` which has a significantly smaller dependency closure at runtime than haskellPackages.shellify.

Oh, that's pretty neat! I think I did that right; at least I get

``` console
$ nix-build ./ -A kmonad
[…]
/nix/store/7pcm931qp1lfb39pxl864pgv3279fwbq-kmonad-0.4.2-bin
```
