From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pythonRelaxBuildDepsHook: init
Date: Mon, 21 Apr 2025 03:55:07 +0000
Message-ID: <382125.rc2051922208@nixpkgs.nixlore.dev>
In-Reply-To: <382125.rc1956658253@nixpkgs.nixlore.dev>
References: <382125@nixpkgs.nixlore.dev> <382125.rc1956658253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382125#discussion_r2051922208
X-GitHub-Login: ShamrockLee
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

@mweinelt What do you think about the attribute set interface?
