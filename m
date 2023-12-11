From: "WinterMute" <WinterMute@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] devkitPPC: init at r44.2
Date: Mon, 11 Dec 2023 17:55:01 +0000
Message-ID: <273547.c1850587228@nixpkgs.nixlore.dev>
In-Reply-To: <273547@nixpkgs.nixlore.dev>
References: <273547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273547#issuecomment-1850587228
X-GitHub-Login: WinterMute
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There's a gazillion distros out there which will be incompatible with your binary releases. You can't reasonably support all of them. As far as the compilers and other tools are concerned, there is no solution that makes sense other than just letting distros do their own packaging.

We do our best. devkitPro tooling is not just devkitPPC and a couple of ancillary files. We provide some 280 packages for our users. For us there is no solution that makes sense other than maintaining our own package manager which installs to a set path. We have already suffered major issues because of people repackaging tools the way they want to with zero regard for the benefits of doing things the way we do.

> > We recommend using pacman to obtain the tools and libraries for that reason and everything is self contained within /opt/devkitpro.
>
> dkP can be its own distro for the target libraries, without depending on the hardcoded /opt path.

The problem is that, unfortunately, many libraries end up with hardcoded paths so we don't really see much option but to stick with a fixed path of the form /opt/<vendor>/...

> Pacman was most likely not the right tool for this. Many programming language communities, as well as modern build systems, have come up with their own solutions that don't require installing libraries to a system location with admin privileges, or hardcoding any paths.

This isn't a decision we took lightly. Ultimately this was the best way to serve our users and to maintain the ability to build a project using devkitPro tooling on most systems regardless of the host OS.

> You can't expect to retain control over this. I was trying to collaborate but you immediately shut me down before I even had the chance.

I asked you to email us & we can try to figure out a way forward. Instead we're met with outright hostility.

> > which ultimately provide poor service to our users.
>
> Ultimately, NixOS users are our users, not yours, so I, as the maintainer of this package set, would be responsible for providing support and forwarding bug reports upstream (i.e. to you) when relevant. This is the normal symbiotic relationship between a distro and its upstream.

This, in our experience, simply doesn't work. Especially if someone who decides to take on the maintenance burden refuses to consider why we went with this approach.

I understand that you think things should be done "the nix way" rather than the "devkitPro way". Like I said we didn't take this approach lightly. We did this for the greater good.
