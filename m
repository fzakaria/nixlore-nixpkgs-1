From: "spacefrogg" <spacefrogg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] factor-lang: Restructure package for easier extension
Date: Fri, 16 Aug 2024 13:21:24 +0000
Message-ID: <287852.rc1719833533@nixpkgs.nixlore.dev>
In-Reply-To: <287852.rc1717088784@nixpkgs.nixlore.dev>
References: <287852@nixpkgs.nixlore.dev> <287852.rc1717088784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287852#discussion_r1719833533
X-GitHub-Login: spacefrogg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/factor.section.md b/doc/languages-frameworks/factor.section.md
> @@ -0,0 +1,187 @@
> [...]
> +image.
> +
> +As per factor convention, your vocabulary `foo.factor` must be in a directory of
> +the same name in addition to one of the previously mentioned vocabulary roots,
> +e.g. `extra/foo/foo.factor`.
> +
> +All extra factor vocabularies reside in
> +`pkgs/development/compilers/factor-lang/scope.nix`.

Factor is not very mature when it comes to inclusion of out-of-tree vocabularies. `FACTOR_ROOT` and `-roots` only for end-user consumption. High-jacking them for distribution did not prove viable in my earlier attempts. Thus, I opted for the first approach, which constructs a new runtime including all vocabularies in a single directory tree.

I will package painter and bresenham as an example.
