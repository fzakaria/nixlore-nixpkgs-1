From: "9ary" <9ary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] devkitPPC: init at r44.2
Date: Mon, 11 Dec 2023 17:01:10 +0000
Message-ID: <273547.c1850489348@nixpkgs.nixlore.dev>
In-Reply-To: <273547@nixpkgs.nixlore.dev>
References: <273547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273547#issuecomment-1850489348
X-GitHub-Login: 9ary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> fwiw: devkitPro do not want their tools repackaged and paths changed.

In that case, I'll just change the package name and remove the rules package which we apparently don't have a license to distribute.

I still have a need for this package, so I'm not going to drop this PR.

> The entire point of what we do is standardisation of the tools and the supplied libraries.

There's a gazillion distros out there which will be incompatible with your binary releases. You can't reasonably support all of them. As far as the compilers and other tools are concerned, there is no solution that makes sense other than just letting distros do their own packaging.

> We recommend using pacman to obtain the tools and libraries for that reason and everything is self contained within /opt/devkitpro.

dkP can be its own distro for the target libraries, without depending on the hardcoded /opt path. Pacman was most likely not the right tool for this. Many programming language communities, as well as modern build systems, have come up with their own solutions that don't require installing libraries to a system location with admin privileges, or hardcoding any paths.

Either way, it's possible to support the prebuilt libraries from upstream with some tricks, but that part doesn't belong inside nixpkgs, which is why the opening message of this PR states that I had other plans.

> Having packages maintained by others risks having out of date and/or incompatible packages

You can't expect to retain control over this. I was trying to collaborate but you immediately shut me down before I even had the chance.

> which ultimately provide poor service to our users.

Ultimately, NixOS users are our users, not yours, so I, as the maintainer of this package set, would be responsible for providing support and forwarding bug reports upstream (i.e. to you) when relevant. This is the normal symbiotic relationship between a distro and its upstream.
