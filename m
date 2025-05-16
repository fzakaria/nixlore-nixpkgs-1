From: "krad246" <krad246@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nodejs 20.19.0
Date: Fri, 16 May 2025 15:18:17 +0000
Message-ID: <402079.c2887024950@nixpkgs.nixlore.dev>
In-Reply-To: <402079@nixpkgs.nixlore.dev>
References: <402079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402079#issuecomment-2887024950
X-GitHub-Login: krad246
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Applied workround (globally used newer version of nodejs as default nodejs package ) by using overlays in my config:
> > ```
> >      modules = [
> >        {
> >           nixpkgs.overlays = [
> >             (self: super: {
> >               #nixfmt-latest = nixfmt.packages."x86_64-darwin".nixfmt;
> >               nodejs = super.nodejs_22;
> >             })
> >           ];
> >        }
> > 
> >        ./configuration.nix
> >        ...
> >      ]
> > ```
> 
> However this is not a permeant fix for nodejs 20 which is in maintaince and this needs to be fixed for [#403336](https://github.com/NixOS/nixpkgs/issues/403336) and fixed for 25.05

Also getting hit by this while building a pre-commit hook for aarch64-darwin. The overlay resolution outlined here didn't get me out of the woods. Though this might be expected if my pre-commit hook is dependent on this specific version of NodeJS.
