From: "DemiMarie" <DemiMarie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/README.md: discourage overrideAttrs within Nixpkgs
Date: Mon, 07 Jul 2025 19:08:52 +0000
Message-ID: <421201.rc2190843218@nixpkgs.nixlore.dev>
In-Reply-To: <421201.patch.0ca42f896882@nixpkgs.nixlore.dev>
References: <421201@nixpkgs.nixlore.dev> <421201.patch.0ca42f896882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421201#discussion_r2190843218
X-GitHub-Login: DemiMarie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/README.md b/pkgs/README.md
> @@ -454,6 +454,22 @@ See the Nixpkgs manual for more details on [standard meta-attributes](https://ni
> [...]
> +* It's not clear when working on an overridden package that it's being overridden elsewhere in Nixpkgs, so `overrideAttrs` and `overridePythonAttrs` are fragile and can break accidentally when the overridden package is changed.
> +* Package maintainers will not be requested for review of overrides, even though they are likely to have important knowledge about the package.
> +* It is easy for overridden packages to be forgotten and remain around long after they are no longer necessary.
> +* Dependency closures end up being bigger than necessary due to unnecessarily including multiple versions of the same package.
> +
> +Instead, keep all instances of the same package next to each other, and try to minimize how many different instances of a package are in Nixpkgs.
> +If you need a patch applied to a dependency, discuss with the maintainer of that dependency whether it would be acceptable to apply to the main version of the package.
> +If you need a different version of a dependency, first try modifying your package to work with the version in Nixpkgs — it's often not very hard! — and if that's not possible, add a proper versioned package for what you need.

This also has a maintainability burden, so even if it is possible it might or might not be the best idea.
