From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitsnip: init at 0.1.1
Date: Sat, 10 May 2025 22:29:14 +0000
Message-ID: <405966.rc2083301571@nixpkgs.nixlore.dev>
In-Reply-To: <405966.patch.e328459f0252@nixpkgs.nixlore.dev>
References: <405966@nixpkgs.nixlore.dev> <405966.patch.e328459f0252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405966#discussion_r2083301571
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

```suggestion
```

`finalAttrs.src.rev` shouldn't be used here since it would break if someone overrides `src` with something that doesn't have a `rev`. You could just use `v${finalAttrs.version}` directly (or `refs/tags/v${finalAttrs.version}` to be precise), but I would prefer to remove the line entirely since we cannot know the actual commit here.
