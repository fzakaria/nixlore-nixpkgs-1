From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anki: 25.02.5 -> 25.07.5
Date: Sat, 02 Aug 2025 16:19:33 +0000
Message-ID: <425219.c3146591941@nixpkgs.nixlore.dev>
In-Reply-To: <425219@nixpkgs.nixlore.dev>
References: <425219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425219#issuecomment-3146591941
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the radio silence here!

It looks like `uv sync` isn't viable for now, it's not reproducible, and I can't figure out any easy way to make it so.

At this point, I think what seems most viable is:

1. Convert `uv.lock` into a bunch of `fetchurl` codes, check that in (effectively a hacky uv2nix script)
2. Setup a local directory of files with those, and use `UV_FIND_LINKS=/path/to/that/dir`, or the `--index` flag to make uv pick those files up

I've actually sorta got that working, though I did quickly find out that `uv` doesn't actually pin build dependencies, like `setuptool` ([upstream issue](https://github.com/astral-sh/uv/issues/5190)), so it still needs a little more fiddling as well.

I'm hoping I'll have something here pretty soon though, this approach seems promising!
