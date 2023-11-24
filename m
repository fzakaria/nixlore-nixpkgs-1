From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Use cuda_compat drivers when available
Date: Fri, 24 Nov 2023 13:08:32 +0000
Message-ID: <267247.c1825654891@nixpkgs.nixlore.dev>
In-Reply-To: <267247@nixpkgs.nixlore.dev>
References: <267247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267247#issuecomment-1825654891
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could we do the same thing with the one from the compat library, and patch its libnvrm* dependencies directly with the right paths

We'd have to get hold of the jetpack `.deb` files in Nixpkgs, which we currently don't package. I also expect that the `libnvrm*` files will turn out to be kernel-locked, and we will have to link them impurely. Doesn't hurt to test though

> I wonder if doing something as dumb as including cuda_compat instead of l4t-cuda there would do the trick.

Indeed. If we deploy a jetpack-nixos, it probably only makes sense to deploy the compat cuda driver, since it offers pretty much a superset of the features in l4t-cuda's libcuda.so

However, I think we'd still want to (try) to link cuda_compat directly to the nixpkgs' apps, because we'd want them to work on vanilla/ubuntu jetsons as well
