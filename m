From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.kmonad: unbreak
Date: Tue, 02 Apr 2024 09:20:26 +0000
Message-ID: <300746.c2031493699@nixpkgs.nixlore.dev>
In-Reply-To: <300746@nixpkgs.nixlore.dev>
References: <300746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300746#issuecomment-2031493699
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes. I know it's not best practice to upload executables to Hackage, but I wasn't the one to do it and at this point I'm just maintaining :)

No, I don’t think any such rule exists. I’d say it depends on the circumstances. I really did not mean to imply any critique with my statement.

> > You might consider enabling separate bin outputs and doing something like `pkgs.kmonad = haskellPackages.kmonad.bin`?
> 
> Do you mind elaborating a bit on this?

Compare, e.g.

https://github.com/NixOS/nixpkgs/blob/a8dd632c26cb4c9738e6773661c7ef4d41bc56d1/pkgs/development/haskell-modules/configuration-nix.nix#L401

together with

https://github.com/NixOS/nixpkgs/blob/a8dd632c26cb4c9738e6773661c7ef4d41bc56d1/pkgs/top-level/all-packages.nix#L13021

This way users can install `pkgs.shellify` which has a significantly smaller dependency closure at runtime than haskellPackages.shellify.
