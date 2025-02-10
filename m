From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] haskellPackages: clean up overrides (part 1)
Date: Mon, 10 Feb 2025 23:10:37 +0000
Message-ID: <381006.rc1950026732@nixpkgs.nixlore.dev>
In-Reply-To: <381006.rc1950011195@nixpkgs.nixlore.dev>
References: <381006@nixpkgs.nixlore.dev> <381006.rc1950011195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381006#discussion_r1950026732
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
> @@ -144767,14 +144767,14 @@ self: {
> [...]
>       , postgresql-libpq, QuickCheck, text
>       }:
>       mkDerivation {
>         pname = "hasql-notifications";
> -       version = "0.2.2.0";
> -       sha256 = "060fz6mwnb7q68v8aah455wmzfgk03a7bnr57zq5dm4wfm8cycaz";
> +       version = "0.2.2.2";
> +       sha256 = "1978z8wxx91dp36gqymr8ncl7yvnmy3l2fm1b2v46llhn339zrfv";

I think what happened is, that I didn't generate the packages again after I rebased on the package set bump with the postgrest PR. In there we do this:
```
  - hasql-notifications < 0.2.3         # 2025-01-19: Needed for building postgrest
```
hasql-notifications had a new version released last week or so, so that came in with your package set bump, but my PR was only merged afterwards.
