From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci: add mergify rules for nixpkgs
Date: Sun, 01 Dec 2024 22:55:21 +0000
Message-ID: <360340.rc1865044170@nixpkgs.nixlore.dev>
In-Reply-To: <360340.rc1864996796@nixpkgs.nixlore.dev>
References: <360340@nixpkgs.nixlore.dev> <360340.rc1864996796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360340#discussion_r1865044170
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.mergify.yml b/.mergify.yml
> @@ -0,0 +1,23 @@
> [...]
> +      - check-success=Process
> +      - check-success=Request
> +      - check-success=Tag
> +      - check-success=editorconfig-check
> +      - check-success=label-pr
> +      - check-success=nix-files-parseable-check
> +      - check-success=nixfmt-check
> +      - check-success=nixpkgs-vet

This is for automatic merging, should we not prefer a human looking at the pull request if `nixfmt` or the `by-name` check fails? cc @infinisil
Afaik `nixfmt` only triggers if the file was formatted before or if it is a new file.
