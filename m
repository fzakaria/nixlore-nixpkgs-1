From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.mkdocs-awesome-nav: 2.10.1 -> 3.0.0
Date: Fri, 21 Mar 2025 11:04:33 +0000
Message-ID: <389086.rc2007348238@nixpkgs.nixlore.dev>
In-Reply-To: <389086.rc1995306200@nixpkgs.nixlore.dev>
References: <389086@nixpkgs.nixlore.dev> <389086.rc1995306200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389086#discussion_r2007348238
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mkdocs-awesome-nav/default.nix b/pkgs/development/python-modules/mkdocs-awesome-nav/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +    # depends on yet-unpackaged mkdocs-multirepo-plugin
> +    "tests/compatibility/test_multirepo.py"
> +    # depends on yet-unpackaged mkdocs-static-i18n plugin
> +    "tests/compatibility/test_static_i18n_folder.py"
> +    "tests/compatibility/test_static_i18n_suffix.py"
> +  ];
> +
> +  meta = with lib; {

> Thank you for the answer. I am aware that top-level with is discouraged, but this is inside a `buildPythonPackage` call, not at the top-level.

Sorry, top-level is not the right term. What I meant is that `with` is discouraged except when it used in very local scenarios (`with lib.maintainers;` for instance).

> So I'd appreciate if we could distinguish more clearly between feedback backed by policy and subjective aesthetics.

This is true, and has been raised already: https://github.com/NixOS/nixpkgs/issues/387072.
We definitely need to write those rules down at some point... (and ideally write a linter for most of them).

> I see this as an instance of the later

I think that getting rid of `lib; ` statements is a widespread stance among committers.
It is recognized to be prone to errors (https://nix.dev/guides/best-practices#with-scopes), although in this case it is not too bad. Yet, committers are progressively removing those from the nixpkgs codebase.

> and would therefore take the liberty as the sole maintainer to leave this as-is, hope that's okay with you

As it is not strictly written down, I will not do anything more than strongly encouraging you to go with the overall consensus. Maybe I missed a strong reason for keeping `with` in this particular case.

> If it was an issue, we would probably need a tree-wide change. At time of writting `rg 'meta = with lib;'|wc -l` yields 21299 instances in nixpkgs master.

Some attempts are being worked on in draft PRs, but treewide PRs at the scale of nixpkgs are tricky and I think they are all stalled right now.



TLDR: not a blocker ;)
