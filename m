From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] autoPatchPkgConfigHook: init
Date: Thu, 17 Apr 2025 20:04:57 +0000
Message-ID: <394610.rc2049566577@nixpkgs.nixlore.dev>
In-Reply-To: <394610.r2776764202@nixpkgs.nixlore.dev>
References: <394610@nixpkgs.nixlore.dev> <394610.r2776764202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394610#discussion_r2049566577
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/patch-pc.py b/pkgs/build-support/setup-hooks/patch-pc.py
> @@ -0,0 +1,52 @@
> [...]
> +
> +    [name, *version_spec] = dep_spec.split(" ")
> +    return " ".join(escape(s) for s in [get_path(name), *version_spec])
> +
> +
> +def print_requires(file: str, private: bool):
> +    requires = (transform_dep_spec(dep) for dep in list_requires(file, private))
> +    print(f"Requires{".private" if private else ""}:", ", ".join(requires))

stylistic nit, feel free to ignore:
```suggestion
    print(f"Requires{".private" if private else ""}: ", end="")
    print(*requires, sep=", ")
```

You could technically also replace `".private" if private else ""` with `".private" * private` because you are checking for `bool` parameter, but honestly don't, that would be too deep into python weirdness. But the `print` is a serious suggestion.
