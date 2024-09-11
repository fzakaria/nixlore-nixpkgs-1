From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgs/README.md: classify and add rules to the naming convention
Date: Wed, 11 Sep 2024 08:52:27 +0000
Message-ID: <340452.rc1753665723@nixpkgs.nixlore.dev>
In-Reply-To: <340452.patch.51aef637353f@nixpkgs.nixlore.dev>
References: <340452@nixpkgs.nixlore.dev> <340452.patch.51aef637353f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340452#discussion_r1753665723
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/README.md b/pkgs/README.md
> @@ -327,43 +327,53 @@ A (typically large) program with a distinct user interface, primarily used inter
> [...]
>  
> -- If a package is a commit from a repository without a version assigned, then the `version` attribute _should_ be the latest upstream version preceding that commit, followed by `-unstable-` and the date of the (fetched) commit. The date _must_ be in `"YYYY-MM-DD"` format.
> -
> -Example: Given a project had its latest releases `2.2` in November 2021, and `3.0` in January 2022, a commit authored on March 15, 2022 for an upcoming bugfix release `2.2.1` would have `version = "2.2-unstable-2022-03-15"`.
> +- For variable name of the package:
>  
> -- If a project has no suitable preceding releases - e.g., no versions at all, or an incompatible versioning / tagging schema - then the latest upstream version in the above schema should be `0`.
> +  - It _must_ be a valid variable name in Nix.

```suggestion
  - It _must_ be a valid identifier in Nix.
```

We even have [a new section in the Nix reference manual just for identifiers](https://hydra.nixos.org/build/272178202/download/1/manual/language/identifiers.html), but we'd have to wait a bit until it's back online on nix.dev.
