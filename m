From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flexget: add libtorrent dependency
Date: Mon, 24 Mar 2025 02:10:39 +0000
Message-ID: <391999.c2746698660@nixpkgs.nixlore.dev>
In-Reply-To: <391999@nixpkgs.nixlore.dev>
References: <391999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391999#issuecomment-2746698660
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should we maybe migrate inputs to the [optional-dependencies attribute](https://nixos.org/manual/nixpkgs/stable/#python-optional-dependencies)?

I think `optional-dependencies` is intended for libraries that are consumed in other python packages rather than end-user packages like this.  It could be used by an end user, but it would be a little cumbersome:

```
flexget.overridePythonAttrs (old: { dependencies = old.dependencies ++ flexget.optional-dependencies.transmission; })
```

I made a proof of concept for adding package options:

https://github.com/corngood/nixpkgs/commit/00447741c0967ceb5fe075a6ea23320b4badde27

Even with everything disabled it only reduced the closure size to 346MiB.

The obvious use for options is to select torrent client support, since most users probably only use one.  However, if we go down that route we're either going to have to leave them all on by default, or make work for users.  I'm not sure the size savings are worth the trouble.
