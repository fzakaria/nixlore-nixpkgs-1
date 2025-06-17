From: "gignsky" <gignsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] nixos/nufetch: init module
Date: Tue, 17 Jun 2025 07:37:19 +0000
Message-ID: <411780.c2979275091@nixpkgs.nixlore.dev>
In-Reply-To: <411780@nixpkgs.nixlore.dev>
References: <411780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411780#issuecomment-2979275091
X-GitHub-Login: gignsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 
> > Hey there, this is my first PR into nixpkgs so forgive me if I ask some dumb questions. 
> 
> No worries!
> 
> > You are correct that this is an attempt to upstream github.com/gignsky/nufetch (a flake I wrote to solve an issue another user was having while trying to bash together a neofetch config with nix), I think that is what you mean? 
> 
> Yes.
> 
> > What do you mean by incorporating this into an actual neofetch module? Are you suggesting that rather than call this nufetch it should just be a module called neofetch? 
> 
> I think so, yeah. 
> 
> > As for neofetch no longer being maintained, while this is true many users including myself still use it and I can imagine that having the ability to extend it via nix would be helpful to more people than just myself. 
> 
> In Nixpkgs we try not to add new functionality to or based on software that's already abandoned upstream - Neofetch is somewhat of an exception because of how popular it still is. 
> 
> > I was also not aware fastfetch existed but will certainly look into it, maybe it needs a module too if it is extensible in a similar way to neofetch, I'll look into that after we get this PR resolved.
> 
> Fastfetch as far as I know uses a [JSON (with comments) config file](https://github.com/fastfetch-cli/fastfetch/wiki/Configuration) instead of a Bash script, which makes sense since it's a native C program and not a Bash script. There isn't a module for it in NixOS at the moment, though it would be a pretty standard [RFC 42](https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md)-style module in my eyes. 
> 
> Overall IMO an approach like this (generating a Bash script) is fairly unconventional in NixOS and it's also really hard to maintain, so personally I wouldn't consider this to be something I want to upstream - both because once it's included in NixOS its API cannot contain any breaking changes for at least one release cycle, and especially since Neofetch isn't even maintained anymore and is up for removal whenever the costs of maintaining it in Nixpkgs outweighs its benefits. Leaving this as an opinionated third-party flake is the best option here, I think, since not everyone would be happy about how this API is laid out.
> 
> 

I appreciate all your insight, I'm going to leave this as a flake and close the PR following your suggestion. I have some time coming up, I will look into a adding a module for fastfetch when I get a moment, I think that would be a great edition! 

Thank you so much for all your help! See ya in the cyberverse!
