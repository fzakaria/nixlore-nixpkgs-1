From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pythonRelaxBuildDepsHook: init
Date: Fri, 14 Feb 2025 19:56:01 +0000
Message-ID: <382125.rc1956653459@nixpkgs.nixlore.dev>
In-Reply-To: <382125.patch.e90a930b8c03@nixpkgs.nixlore.dev>
References: <382125@nixpkgs.nixlore.dev> <382125.patch.e90a930b8c03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382125#discussion_r1956653459
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/hooks/default.nix b/pkgs/development/interpreters/python/hooks/default.nix
> @@ -230,6 +230,29 @@ in
> [...]
> +          _pythonRelaxBuildDepsHook() {
> +            PYTHONPATH="${packaging}/${pythonSitePackages}:${tomlkit}/${pythonSitePackages}:$PYTHONPATH" \
> +              ${pythonInterpreter} ${./python-relax-build-deps-hook.py}
> +          }
> +
> +          preConfigureHooks+=(_pythonRelaxBuildDepsHook)
> +        '';
> +      })

This could be plonked in a text file (using `makeHook`'s substitution mechanism) but it seems worse:
anyone reading the code would have to first open `python-relax-build-deps-hook.sh`, only to find out it's a trivial stub and follow to the actual implementation instead.
