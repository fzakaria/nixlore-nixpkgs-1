From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nexusmods-app: refactor the unfree variant
Date: Thu, 01 Aug 2024 11:51:57 +0000
Message-ID: <331355.c2262848081@nixpkgs.nixlore.dev>
In-Reply-To: <331355@nixpkgs.nixlore.dev>
References: <331355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331355#issuecomment-2262848081
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Removed the `enableUnfree` argument; instead users should override the `_7zz` argument.
> 
> What's the rationale for this? It feels like it leaks a bunch of details about what makes the package free vs. unfree into `all-packages.nix`. `enableUnfree` seems to be used in a few other places.

My thought process was that it's not really the `nexusmods-app` that is free/unfree, but rather its dependency.

I haven't looked too hard, but I assume `enableUnfree` is normally used when the package itself has an optional unfree feature or multiple optional unfree dependencies?

My assumption was that it'd be better to remove the abstraction, exposing the details to end-users who wanted to override the package themselves.

---

I'm happy to add it back, since it is probably a simpler interface for end-users. Although saying that, `nexusmods-app-unfree` itself is _intended_ to be the "simple" interface.

While I've been using the nix language and module systems for a bit, this is my first time _packaging_ something, so I appreciate all the feedback and guidance I can get!

If we add the `enableUnfree` argument back, should it be done in such a way that users can still provide an unfree `_7zz` without us then overriding its `enableUnfree` argument?

e.g. `pkgs.nexusmods-app.override { _7zz = pkgs._7zz.override { enableUnfree = true; }; }` wouldn't work without this PR, because `nexusmods-app`'s `enableUnfree` argument would internally override `_7zz`'s back to false.
