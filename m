From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixVersions.nix_2_26: fix cross
Date: Wed, 26 Mar 2025 18:59:14 +0000
Message-ID: <392832.c2755471160@nixpkgs.nixlore.dev>
In-Reply-To: <392832@nixpkgs.nixlore.dev>
References: <392832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392832#issuecomment-2755471160
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I think splitting it up currently doesn’t give a practical benefit.
> 
> IMO there are huge practical benefits, and I wrote an RFC about better layering to spell them out, but it takes a while for these things to bake. For example, we wouldn't need any `nixForLinking` if everything was using the right stuff downstream.

Getting rid of one alias doesn't seem a good enough reasons to have this much complexity in nixpkgs.

> 
> > (And even if the override is sketchy, we probably should not change the public flag API of a package as central as Nix without a deprecation cycle or at least an explicit error message.)
> 
> The "nix everything" was supposed to be the compat shim. IMO once we're fully transitioned over, nothing should be using it.

I am voting for a simpler meson package until this transition is actually being finished.

> 
> > I think the complexity of packaging/components.nix would have generated substantial review feedback
> 
> I would like to do that. We're pioneering a lot of stuff, including file sets, so there are a lot of idioms to be shaken out.
> 
> > But I’m more concerned about the fact that the freeze is on the horizon and stuff is still broken because of it.
> 
> Yeah, that is the frustrating part. It's been 6 months since we "just" delayed Meson for 24.11, and somehow it still feels like we are running out out of time.

I also feel like I no longer have a good overview what differences between the nixpkgs and the nix repo is. There subtle different.
