From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Revert "{citra,yuzuPackages}: remove package"
Date: Wed, 13 Mar 2024 16:32:43 +0000
Message-ID: <295587.c1994902068@nixpkgs.nixlore.dev>
In-Reply-To: <295587@nixpkgs.nixlore.dev>
References: <295587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295587#issuecomment-1994902068
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maintenance burden also happens when we do any changes in dependencies that can break because a package depends in an older version of this package.

Sure. If yuzu should actually break because of a deeply incompatible dep upgrade in a year or so, you can remove it.

(Not without asking its maintainers to make it compatible with reasonable notice beforehand of course.)

> who handles those fixes is upstream, but without an upstream who is going to do those?

...us? We're a distro. We make software compatible with the rest of the package set. That's our job. We patch software *all the time*.

There is absolutely no reason why we wouldn't be able to have compat patches. Many of us have created such patches without any upstream help before. It's quite common to have to patch around Nixpkgs-specific issues.  
You don't need a responsive upstream to do that (or at least I never did). Having one is preferable of course but not required. 

That's all of course *if that case were to even materialise*. We're talking about a scenario where:

1. A deep incompatibility is brought about in an update of a dep that affects yuzu
2. Yuzu is the only significant breakage
3. Yuzu maintainers are not able to patch around the issue
4. Maintainers of the dep somehow decide it's not worth breaking a known abandoned package

Then and only then would yuzu become a minor burden.

***

I do not feel like discussing this "argument" about the source being MIA being a critical issue any further. The only "argument" against it I've seen so far is blatant whatboutism. Are you going to ask me next what would happen if the bytes of the cached src on cache.nixos.org were to flip?

Yeah of course it's not great to not have the source available upstream. It's an actual issue that should be resolved.

It's not at all a critical one however. If the package breaks because of it in a month, so what? Let it break when that actually happens and don't artificially break it because it could *potentially* be broken in the future (maybe).

I don't cut my arm off to go skiing because I could potentially break it when I fall. That makes no sense at all.
