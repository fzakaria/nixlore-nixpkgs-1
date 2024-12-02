From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci: add mergify rules for nixpkgs
Date: Mon, 02 Dec 2024 07:09:19 +0000
Message-ID: <360340.rc1865327753@nixpkgs.nixlore.dev>
In-Reply-To: <360340.rc1864996519@nixpkgs.nixlore.dev>
References: <360340@nixpkgs.nixlore.dev> <360340.rc1864996519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360340#discussion_r1865327753
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.mergify.yml b/.mergify.yml
> @@ -0,0 +1,23 @@
> [...]
> +      - check-success=editorconfig-check
> +      - check-success=label-pr
> +      - check-success=nix-files-parseable-check
> +      - check-success=nixfmt-check
> +      - check-success=nixpkgs-vet
> +    merge_method: rebase
> +    # queue up to 5 pull requests at a time
> +    batch_size: 5

Well we can always increase it. This is just a trade off so that if one pull request fails the merge queue doesn't have to split things up. Just now it seems that on average  (using the weekly statistics) we would have one pull request in the pipeline.
