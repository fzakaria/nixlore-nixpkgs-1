From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add option in nix-ld module to load all libraries installed in the system
Date: Fri, 23 May 2025 11:56:59 +0000
Message-ID: <354513.c2904186845@nixpkgs.nixlore.dev>
In-Reply-To: <354513@nixpkgs.nixlore.dev>
References: <354513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354513#issuecomment-2904186845
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 1. yet one solution is to simply hard-code a large list of good candidates.

You can already do that in your config and just add a hundred libraries into the option but from my experience with this, it would be a pretty bad default and can easily cause very strange errors that are not explainable. Also it would bloat the default closure size quite a lot.

> 2\. because steam "uses its own runtime".

Yep. Steam downloads it's own runtime which is guaranteed to be compatible and causes way less incompatibilities and reduces maintenance a lot. It had been abused since years as a grab bag for everything but it never was intended to be that.

> So it seems like the best solution would be to add one option in nix-ld to automatically pull a large list of dependencies. 

No, that would be a very bad solution and easily can produce very strange and hard to debug errors and break things. It should be used careful and not in a shotgun approach where just everything is written into it.

> we should probably add more.

That won't scale well and just adding and adding to a list makes it unmaintainable. There is no target defined and no program for which it should work. A recent example I came across was libsoup 2 and 3 which cannot be loaded at the same time and a program that has that just crashes. Similar things will apply to other libraries and programs.

---

The solution to your problem is to either package the programs in nix, use targeted fhsenv's or expand your nix-ld config with everything you need.
