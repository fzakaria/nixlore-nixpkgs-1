From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsMusl.jdk8: mark broken for musl
Date: Wed, 17 Jan 2024 20:34:37 +0000
Message-ID: <281621.c1896646863@nixpkgs.nixlore.dev>
In-Reply-To: <281621@nixpkgs.nixlore.dev>
References: <281621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281621#issuecomment-1896646863
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure if it makes sense to start marking everything as broken on musl that doesn't build. You are going to add _a lot of_ `broken = stdenv.isMusl` in that case...

Better than building it every time and finding out some inner dependency is broken. As Musl doesn't have cache, builds are longer.

Every PR I have opened to report breakage is specific to the package and not some downstream breakage. So, it is not all packages that are being marked broken but just the packages that need to be marked broken to avoid long builds.

Also, I find a chore and tiring having to do this. But someone has to do the dirty work.

Some problems have a known solution from others, so it is important to make it known what is broken, so others can chime in. For example, the php package, I got a helpful hint. And maintainers might have an interest in fixing their packages, which just happened to [pony](https://github.com/NixOS/nixpkgs/issues/281592#issuecomment-1897566730).

Once the specific broken packages are marked broken, the set of packages that are needed to be built is smaller, making build resource usage lower, hopefully enabling to cache musl. Cache is important for CI builds and to avoid regressions, such as [this](281323).

So it is a step in the right direction for the musl ecosystem to flourish.
