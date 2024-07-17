From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `pythonRelaxDepsHook` doesn't work for `pyproject.toml` constraints?
Date: Wed, 17 Jul 2024 15:53:18 +0000
Message-ID: <327941.c2233651733@nixpkgs.nixlore.dev>
In-Reply-To: <327941@nixpkgs.nixlore.dev>
References: <327941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327941#issuecomment-2233651733
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > The `pythonRelaxDepsHook` has no effect on build time dependencies, such as
> > those specified in `build-system`. If a package requires incompatible build
> > time dependencies, they should be removed in `postPatch` through
> > `substituteInPlace` or similar.
> 
> This is a limitation of modifying the metadata of the resulting wheel, where we can only account for runtime dependencies.

I read that part, I just thought that it is not trivial to figure out (if you are not a Python developer) that `pyproject.toml` may also specify build time dependencies, and hence `pythonRelaxDepsHook` won't help with those dependencies.

I was also thinking of perhaps extending it's behavior to also edit `pyproject.toml` in a more Nixy way, or to create a new hook just for `pyproject.toml`...
