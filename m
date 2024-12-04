From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchgit{,hub}: add tag argument
Date: Wed, 04 Dec 2024 17:57:53 +0000
Message-ID: <355973.rc1870030982@nixpkgs.nixlore.dev>
In-Reply-To: <355973.patch.e9a31f51468e@nixpkgs.nixlore.dev>
References: <355973@nixpkgs.nixlore.dev> <355973.patch.e9a31f51468e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355973#discussion_r1870030982
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchgit/default.nix b/pkgs/build-support/fetchgit/default.nix
> @@ -59,12 +62,30 @@ lib.makeOverridable (lib.fetchers.withNormalizedHash { } (
> [...]
> +      assert (otherIsNull rev);
> +      "refs/tags/${tag}"
> +    else if rev != null then
> +      assert (otherIsNull tag);
> +      rev
> +    else
> +      # FIXME fetching HEAD if no rev or tag is provided is problematic at best
> +      "HEAD";

Nice! I really like this construction.
