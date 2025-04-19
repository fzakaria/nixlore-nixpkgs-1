From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] autoPatchPkgConfigHook: init
Date: Sat, 19 Apr 2025 13:11:26 +0000
Message-ID: <394610.rc2051473243@nixpkgs.nixlore.dev>
In-Reply-To: <394610.rc2049583793@nixpkgs.nixlore.dev>
References: <394610@nixpkgs.nixlore.dev> <394610.rc2049583793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394610#discussion_r2051473243
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/patch-pc.py b/pkgs/build-support/setup-hooks/patch-pc.py
> @@ -0,0 +1,52 @@
> [...]
> +        return s.replace("#", "\\#")
> +
> +    [name, *version_spec] = dep_spec.split(" ")
> +    return " ".join(escape(s) for s in [get_path(name), *version_spec])
> +
> +
> +def print_requires(file: str, private: bool):
> +    requires = (transform_dep_spec(dep) for dep in list_requires(file, private))

I don't write a lot of Python but my understanding is that list comprehensions are considered more pythonic than the functional equivalents, e.g., see [here](https://www.artima.com/weblogs/viewpost.jsp?thread=98196).
