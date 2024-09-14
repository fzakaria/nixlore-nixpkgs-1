From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: remove environment.noXlibs
Date: Sat, 14 Sep 2024 20:41:19 +0000
Message-ID: <341717.c2351145772@nixpkgs.nixlore.dev>
In-Reply-To: <341717@nixpkgs.nixlore.dev>
References: <341717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341717#issuecomment-2351145772
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This PR came after a very long discussion on Matrix involving Sandro where the problems of the module and the burden it causes on users, people giving support, and maintainers for the benefit of few were discussed, unfortunately to no productive end :(

Which was started by a ping and afterwards immediately mentioning that a module I maintain and use should be completely removed and then downwards lecturing on me how bad, broken and terrible it is without leaving the idea open to letting me improve any aspect of it. If we want to have a productive discussion, there must be room to improve things. If the discussion is started with a made up mind and outcome, there won't be sparks of new ideas.

I've talked to a handful of people since then and got several good ideas how to improve things and make the module fit better to what it actually does.

> noXlibs reminds me of the removed gnu module: it seems to express a preference that many people might have

Which was in #260570

After taking a quick look at the module it is immediately clear that the module was in no good shape. There where lots of open TODOs, it didn't have a proper commit in almost 10 years and you cannot just replace service a (like openssh) with service b (lsh).

I think it is unfair to compare noXlibs to gnu based on that.

> Since those PRs all need review and package maintainers could have issues with or even block them

> it acting as “leverage to get in new options for packages” as you mentioned on Matrix – just increases the burden it places on other maintainers.

So as a package maintainer I can also block required patches for musl or darwin, I am hearing about that the first time, or where is this going? Those options set by the noXlibs module are usually options which exist upstream and just get properly exposed in the nix package. No custom hacks.

Or do you want to say musl and darwin are also burden for maintainers?

I don't think that is what you are trying to say and I must probably misunderstand things.

> it seems like to achieve the desired end of the module it is already necessary for you to have local patches to the module and packages while waiting on a merge.

This is just an assumption with no proof. I in fact have currently zero local overlays regarding noXlibs and I encourage everyone that still has some, to upstream them.

Since I did the last change to noXlibs I started using a few new services without any problems. Also the other nixos vms I maintain and support didn't have a regression since the 23.11 upgrade and we added several more since then.

> Having to overlay, patch, or include things in your Nixpkgs fork locally while waiting on PR review is a normal part of advanced NixOS usage, especially if you don’t have commit access. 

Same, I manage two https://github.com/superSandro2000/nixpkgs https://github.com/NuschtOS/nuschtpkgs/tree/backports-24.05

> the trade‐offs it actually makes in practice are sufficiently niche that it is a massive footgun.

I don't think that's true. Just today I got to know that a friend was using the overlay on purpose and I haven't lobbied for it and always tell people about the drawbacks which soon is also properly reflected in the description.

I admit that the usecase is a bit niche but I am confident that there are more users out there than you think there are but they are just silent.

> but we have few ways of effectively informing users about in‐tree things that are not blunt instruments, sadly.

Well, we can hack around it. We can change the option name and then make people update their configs by hand without using mkRenamedOptionModule. We also have assertions and warnings and I just got the idea in a productive discussion with a friend that we should add assertions to the module when eg. a graphical system is used.

You'll find that in code in #341909

> Not everyone’s modules and configurations are in NixOS. That’s unsustainable. Things have to pass a threshold of non‐shooting‐self‐in‐foot usefulness to be in the tree, and those have to be weighed against the burden they place on the rest of the project in terms of maintenance and support.

I know and things that don't fit that are also not upstream by me but usually land in https://github.com/NuschtOS/nixos-modules

> https://github.com/NixOS/nixpkgs/issues/319102 and https://github.com/NixOS/nixpkgs/pull/319122 remained open for months without resolution.

I already wanted to remove noXlibs from the minimal profile in December 2022 https://github.com/NixOS/nixpkgs/pull/205318 but when I nudged people on matrix about it, they didn't support the idea and then I forgot about it.

But we have now taken care of that and it is no longer set.

----

Also to clarify some things: I didn't start the module. It was initiated by 7c6f434c 15 years ago and gained overlays in https://github.com/NixOS/nixpkgs/commit/a3e6df6ee2510857a6826759a084b6d79c4f1349 to remove graphical dependencies when using NetworkManager on a server. Some 2 years ago I started to use it and contributed fixes for new services and changes in nixpkgs to it. I only added myself as codeowner in https://github.com/NixOS/nixpkgs/commit/dd1e8069ce861b13cf48ec0f7166b13eba45b139 to get pinged about new PRs since ofborg doesn't work for modules.
