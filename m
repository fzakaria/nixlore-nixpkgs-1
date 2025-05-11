From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitsnip: init at 0.1.1
Date: Sun, 11 May 2025 11:01:45 +0000
Message-ID: <405966.rc2083488023@nixpkgs.nixlore.dev>
In-Reply-To: <405966.rc2083301571@nixpkgs.nixlore.dev>
References: <405966@nixpkgs.nixlore.dev> <405966.rc2083301571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405966#discussion_r2083488023
X-GitHub-Login: Adda0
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

I have seen quite a few people use this pattern in nixpkgs, and furthermore, set the commit to the tag version. Should one fix these instances in those packages as well, then?

Other than that, I would personally prefer to keep it here, but set the commit to the tag (`refs/tags/v${finalAttrs.version}`). It does uniquely specify a commit and is better than nothing, in my eyes. Similarly, I could set the build date here as well, but that would be something like 1970-01-01. Not sure what the preferred approach is as every package does its own thing...
