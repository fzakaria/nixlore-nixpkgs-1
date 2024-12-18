From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/eval: Request reviews from changed package maintainers
Date: Wed, 18 Dec 2024 06:19:19 +0000
Message-ID: <366046.rc1889678073@nixpkgs.nixlore.dev>
In-Reply-To: <366046.patch.b844cba4e6fc@nixpkgs.nixlore.dev>
References: <366046@nixpkgs.nixlore.dev> <366046.patch.b844cba4e6fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366046#discussion_r1889678073
X-GitHub-Login: FliegendeWurst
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

If possible I would use the `githubId` instead, as sometimes accounts are renamed and the list not updated. (see #362419)
