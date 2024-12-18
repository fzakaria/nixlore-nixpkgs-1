From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/eval: Request reviews from changed package maintainers
Date: Wed, 18 Dec 2024 21:15:38 +0000
Message-ID: <366046.rc1890844681@nixpkgs.nixlore.dev>
In-Reply-To: <366046.rc1889678073@nixpkgs.nixlore.dev>
References: <366046@nixpkgs.nixlore.dev> <366046.rc1889678073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366046#discussion_r1890844681
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/eval/compare/maintainers.nix b/ci/eval/compare/maintainers.nix
> @@ -0,0 +1,123 @@
> [...]
> +
> +  attrsWithModifiedFiles = builtins.filter (pkg: anyMatchingFiles pkg.filenames) attrsWithFilenames;
> +
> +  listToPing = lib.lists.flatten (
> +    builtins.map (
> +      pkg:
> +      builtins.map (maintainer: {
> +        handle = lib.toLower maintainer.github;

Done! https://github.com/NixOS/nixpkgs/pull/366046/commits/b844cba4e6fcac4c4ceef81e481a5f93a01e4631
