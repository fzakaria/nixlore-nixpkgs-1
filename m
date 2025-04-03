From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pythonRelaxBuildDepsHook: init
Date: Thu, 03 Apr 2025 13:08:18 +0000
Message-ID: <382125.rc2026962735@nixpkgs.nixlore.dev>
In-Reply-To: <382125.rc1956658253@nixpkgs.nixlore.dev>
References: <382125@nixpkgs.nixlore.dev> <382125.rc1956658253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382125#discussion_r2026962735
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/hooks/python-relax-build-deps-hook.py b/pkgs/development/interpreters/python/hooks/python-relax-build-deps-hook.py
> @@ -0,0 +1,42 @@
> [...]
> +        r = Requirement(name)
> +        r.specifier = SpecifierSet(spec)
> +        return r
> +
> +    relaxDeps = {
> +        name: requirementWithSpec(name, spec)
> +        for name, spec in relexDeps.items()
> +    }

I take that back: the list form permits writing something like `[ "foo =1" "foo =2" ]`, which would be messier to even just find and error-out on.

While the attrset form diverges from `pythonRelaxDeps`' (current) API, it entirely obviate this issue, so I believe this should be the only accepted form instead.

FWIW, it looks like `pythonRelaxDepsHook` does not check either for redundant entries.

What do you think, @ShamrockLee ?
