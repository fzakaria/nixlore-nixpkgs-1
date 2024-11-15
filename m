From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchgit{,hub}: add tag argument
Date: Fri, 15 Nov 2024 04:54:36 +0000
Message-ID: <355973.rc1843188184@nixpkgs.nixlore.dev>
In-Reply-To: <355973.patch.e9a31f51468e@nixpkgs.nixlore.dev>
References: <355973@nixpkgs.nixlore.dev> <355973.patch.e9a31f51468e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355973#discussion_r1843188184
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchgit/default.nix b/pkgs/build-support/fetchgit/default.nix
> @@ -11,7 +11,12 @@
> [...]
>  in
>  lib.makeOverridable (lib.fetchers.withNormalizedHash { } (
> -{ url, rev ? "HEAD", leaveDotGit ? deepClone
> +# NOTE Please document parameter additions or changes in
> +#   doc/build-helpers/fetchers.chapter.md
> +{ url
> +, tag ? null
> +, rev ? if tag != null then tag else "HEAD" # FIXME fetching HEAD by default is problematic at best

Shouldn't it be using "refs/tags/..." ?

```suggestion
, rev ? if tag != null then "refs/tags/${tag}" else "HEAD" # FIXME fetching HEAD by default is problematic at best
```
