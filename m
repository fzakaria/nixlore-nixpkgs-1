From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] license-compliance-hook: init
Date: Mon, 04 Nov 2024 22:04:58 +0000
Message-ID: <353697.c2455794846@nixpkgs.nixlore.dev>
In-Reply-To: <353697@nixpkgs.nixlore.dev>
References: <353697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353697#issuecomment-2455794846
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes it does:
> 
> ```nix
>   includeLicenses = {
>     MIT = "LICENSE";
>   };
> ```

In that case, I‘m not sure how this is meant to really be better than `postInstall = "cp LICENSE $out";`, which indeed would handle the majority of packages, which is why `stdenv` should probably do something like (a more sophisticated version of) it. OTOH, it would not do anything about shipping 500 copies of the GPL on every system, which I thought was the aim here.

> If `meta.licenses` can scale, so can this.

It doesn’t really: our licence information is frequently inaccurate and even when it’s not outright inaccurate we usually miss many licences from big projects that mix a lot of code from different sources together. That’s why checking the two against each other would be a big benefit.

> Also, this isn't designed to be a permanent solution. This is just designed to be a means to achieve licence compliance until more automated tools can be used to replace it.

I think that the risk any individual package without an actively hostile upstream poses is very minimal; FOSS is generally based on goodwill, and few developers have the desire to take legal action against a Linux distribution making a good‐faith effort to distribute their code. It’s only when you start thinking about the whole tree that the situation looks dodgy, which is why we need solutions that can scale. I really think this is the wrong way to go about approaching the problem.

FWIW, `lib.licenses.publicDomain` is definitely incorrect for a package of licence texts, which are not machine‐generated at all…
