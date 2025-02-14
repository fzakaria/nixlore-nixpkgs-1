From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pythonRelaxBuildDepsHook: init
Date: Fri, 14 Feb 2025 20:01:10 +0000
Message-ID: <382125.rc1956658253@nixpkgs.nixlore.dev>
In-Reply-To: <382125.patch.7317d0f0b4dc@nixpkgs.nixlore.dev>
References: <382125@nixpkgs.nixlore.dev> <382125.patch.7317d0f0b4dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382125#discussion_r1956658253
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

While I like the idea of going `pythonRelaxBuildDeps.foo = ">1, <2";` or such, especially if version constraints need to be (in part) programatically generated

... I'm not sure the usecase is there at the moment, and it comes with non-negligible complexity (~20% of the code, and among the less nice-to-read parts)

PS: To be clear, this is semantically-equivalent and would remain supported
```nix
pythonRelaxBuildDeps = [
  "foo >1, <2"
  # ...
];
```
