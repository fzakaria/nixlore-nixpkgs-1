From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitsnip: init at 0.1.1
Date: Sun, 11 May 2025 18:41:10 +0000
Message-ID: <405966.rc2083591974@nixpkgs.nixlore.dev>
In-Reply-To: <405966.rc2083301571@nixpkgs.nixlore.dev>
References: <405966@nixpkgs.nixlore.dev> <405966.rc2083301571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405966#discussion_r2083591974
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitsnip/package.nix b/pkgs/by-name/gi/gitsnip/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  };
> +
> +  vendorHash = "sha256-m5mBubfbXXqXKsygF5j7cHEY+bXhAMcXUts5KBKoLzM=";
> +
> +  ldflags = [
> +    "-s -w"
> +    "-X github.com/dagimg-dot/gitsnip/internal/cli.version=${finalAttrs.version}"
> +    "-X github.com/dagimg-dot/gitsnip/internal/cli.commit=${finalAttrs.src.rev}"

> I have seen quite a few people use this pattern in nixpkgs, and furthermore, set the commit to the tag version. Should one fix these instances in those packages as well, then?

Yes, there seems to be a number of packages that use `finalAttrs.src.rev` (or similar) where it's not necessary, I guess most of them in `meta.changelog`. I do think these instances should be fixed as well since it usually makes it harder to override the `src`. In this package for example if you wanted to override `src` to a path in the Nix store you would also have to override `ldflags` because `finalAttrs.src` would now refer to the path and paths don't have attributes.

> Other than that, I would personally prefer to keep it here, but set the commit to the tag (refs/tags/v${finalAttrs.version}). It does uniquely specify a commit and is better than nothing, in my eyes.

In most cases this is true but tags can be deleted and re-created to point to a different commit (unfortunately this actually happens from time to time). Of course this isn't really a problem here, just something to keep in mind, but that is the reason why I would have removed this line. But setting it to the version is fine for me as well.
