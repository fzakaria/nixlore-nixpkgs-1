From: "rabejens" <rabejens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ags (unstable): systemtray service not working (missing packages)
Date: Thu, 03 Oct 2024 18:18:02 +0000
Message-ID: <306446.c2392039027@nixpkgs.nixlore.dev>
In-Reply-To: <306446@nixpkgs.nixlore.dev>
References: <306446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306446#issuecomment-2392039027
X-GitHub-Login: rabejens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Experienced the same issue, so I played around a bit looking for a solution.
> 
> As a beginner Nix user, I'm using neither flakes nor home manager, to get a feel for everything first. If anyone reading this identifies with this; the solution is to add the following to your `configuration.nix`:
> 
> ```
>   nixpkgs.overlays = [
>     (final: prev:
>     {
>       ags = prev.ags.overrideAttrs (old: {
>         buildInputs = old.buildInputs ++ [ pkgs.libdbusmenu-gtk3 ];
>       });
>     })
>   ];
> ```
> 
> In short, we're telling Nix to take the `ags` derivation, but extend the buildInputs attribute with the required package.
> 
> I would be happy to submit a PR to fix this, but I've compared with the 1.8.0 release and it seems there are more missing build inputs (see https://github.com/Aylur/ags/blob/v1.8.0/nix/default.nix). I'm not sure about the rationale behind these omissions. Perhaps @foo-dogsquared knows more?

Even if you are using flakes you can put this snippet into the nix file in which you install ags.
