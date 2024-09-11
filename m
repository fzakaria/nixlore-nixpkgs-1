From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgs/README.md: classify and add rules to the naming convention
Date: Wed, 11 Sep 2024 10:57:38 +0000
Message-ID: <340452.rc1754059827@nixpkgs.nixlore.dev>
In-Reply-To: <340452.rc1753675496@nixpkgs.nixlore.dev>
References: <340452@nixpkgs.nixlore.dev> <340452.rc1753675496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340452#discussion_r1754059827
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/README.md b/pkgs/README.md
> @@ -327,43 +327,53 @@ A (typically large) program with a distinct user interface, primarily used inter
> [...]
> -- If a project has no suitable preceding releases - e.g., no versions at all, or an incompatible versioning / tagging schema - then the latest upstream version in the above schema should be `0`.
> +  - It _must_ be a valid variable name in Nix.
>  
> -Example: Given a project that has no tags / released versions at all, or applies versionless tags like `latest` or `YYYY-MM-DD-Build`, a commit authored on March 15, 2022 would have `version = "0-unstable-2022-03-15"`.
> +  - If the `pname` starts with a digit, the variable name _should_ be prefixed with an underscore — e.g., the corresponding variable name for `0ad` should be `_0ad`. Otherwise the variable name _should not_ be prefixed with an underline.
>  
> -- Dashes in the package `pname` _should_ be preserved in new variable names, rather than converted to underscores or camel cased — e.g., `http-parser` instead of `http_parser` or `httpParser`. The hyphenated style is preferred in all three package names.
> +  - Dashes in the package `pname` _should_ be preserved in new variable names, rather than converted to underscores or camel cased — e.g., `http-parser` instead of `http_parser` or `httpParser`.

Does this infer that hyphenate is more preferable than snake/camel case? Should we convert snake/camel case to hyphenate?
