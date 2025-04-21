From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pythonRelaxBuildDepsHook: init
Date: Mon, 21 Apr 2025 04:15:32 +0000
Message-ID: <382125.rc2051930679@nixpkgs.nixlore.dev>
In-Reply-To: <382125.rc1956658253@nixpkgs.nixlore.dev>
References: <382125@nixpkgs.nixlore.dev> <382125.rc1956658253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382125#discussion_r2051930679
X-GitHub-Login: mweinelt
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

From experience, I mostly just remove the constraint instead of mutating it. We just need to deal with overzealous pinning here.
