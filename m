From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchgit{,hub}: add tag argument
Date: Mon, 18 Nov 2024 14:11:39 +0000
Message-ID: <355973.rc1846658088@nixpkgs.nixlore.dev>
In-Reply-To: <355973.patch.e9a31f51468e@nixpkgs.nixlore.dev>
References: <355973@nixpkgs.nixlore.dev> <355973.patch.e9a31f51468e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355973#discussion_r1846658088
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchgit/default.nix b/pkgs/build-support/fetchgit/default.nix
> @@ -13,7 +13,10 @@ in
>  lib.makeOverridable (lib.fetchers.withNormalizedHash { } (
>  # NOTE Please document parameter additions or changes in
>  #   doc/build-helpers/fetchers.chapter.md
> -{ url, rev ? "HEAD", leaveDotGit ? deepClone
> +{ url
> +, tag ? null
> +, rev ? if tag != null then "refs/tags/${tag}" else "HEAD" # FIXME fetching HEAD by default is problematic at best

As a follow-on PR, what do you think about making the problematic default `lib.warn "fetching HEAD by default; this will become an error in xx.yy" "HEAD"` or something similar here?
