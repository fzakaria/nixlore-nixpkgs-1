From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zoekt: fix homepage url
Date: Fri, 10 May 2024 03:11:28 +0000
Message-ID: <310490.c2103779448@nixpkgs.nixlore.dev>
In-Reply-To: <310490@nixpkgs.nixlore.dev>
References: <310490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310490#issuecomment-2103779448
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Lemme adopt this!
> 
> @AndersonTorres go ahead, I wanted to adapt it, but i couldn't update it. Do you want me to add you in this pr?
> 
> On latest commit:
> 
> ```
> go: go.mod requires go >= 1.22 (running go 1.21.10; GOTOOLCHAIN=local)
> ```
> 
> When changing to `buildGo122Module`, i get another failure:
> 
> ```
> error:
>        … while calling a functor (an attribute set with a '__functor' attribute)
> 
>          at /home/sigmanificient/nixpkgs/lib/customisation.nix:264:13:
> 
>           263|     in if missingArgs == {}
>           264|        then makeOverridable f allArgs
>              |             ^
>           265|        # This needs to be an abort so it can't be caught with `builtins.tryEval`,
> 
>        … while evaluating a branch condition
> 
>          at /home/sigmanificient/nixpkgs/lib/customisation.nix:148:7:
> 
>           147|     in
>           148|       if isAttrs result then
>              |       ^
>           149|         result // {
> 
>        (stack trace truncated; use '--show-trace' to show the full trace)
> 
>        error: function 'anonymous lambda' called with unexpected argument 'buildGoModule'
> 
>        at /home/sigmanificient/nixpkgs/pkgs/tools/text/zoekt/default.nix:1:1:
> 
>             1| { lib
>              | ^
>             2| , buildGo122Module
> ```

@Sigmanificient you should change buildGoModule in all-packages.nix as per

https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name#changing-implicit-attribute-defaults
