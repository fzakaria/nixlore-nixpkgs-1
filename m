From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uv: Build as a standalone without Python
Date: Sun, 24 Nov 2024 00:51:56 +0000
Message-ID: <357113.c2495726070@nixpkgs.nixlore.dev>
In-Reply-To: <357113@nixpkgs.nixlore.dev>
References: <357113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357113#issuecomment-2495726070
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Even bringing an unrelated Python into the _build closure_ is hugely problematic.
> This causes rebuilds of downstream packages that depend on the top-level attribute just because it's needlessly tacked on Python interpreter of some arbitrary version.

So just to make sure I understand, what you're railing against is the following dependency graph:
```
python3.12 -> uv -> (package built with uv)
```

And instead what you expect is:
```
             python3.12
                 |
                 v
uv -> (package built with uv)
```

If `python3.12` changes, then `package built with uv` is going to rebuild anyway. But this is the extra step that bothers you?

> This is _unacceptable_ for a build tool.

What is your opinion about using `setuptools` as a build tool for python? should we remove the python dependency there too? or is this one acceptable?

Should we remove `haskell` dependency from `cabal`? Do you think `cargo` should not depend on `rust` (yes I know it ships in the same tree, playing devil's advocate here)?

As far as I can tell, this looks fairly acceptable.
