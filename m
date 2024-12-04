From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci: init get-merge-commit workflow
Date: Wed, 04 Dec 2024 19:09:40 +0000
Message-ID: <361494.rc1870143388@nixpkgs.nixlore.dev>
In-Reply-To: <361494.rc1869949503@nixpkgs.nixlore.dev>
References: <361494@nixpkgs.nixlore.dev> <361494.rc1869949503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361494#discussion_r1870143388
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/actions/get-merge-commit/action.yml b/.github/actions/get-merge-commit/action.yml
> @@ -0,0 +1,35 @@
> [...]
> +
> +outputs:
> +  mergedSha:
> +    description: "The merge commit SHA"
> +    value: ${{ steps.merged-sha-generator.outputs.mergedSha }}
> +
> +runs:
> +  using: "composite"

Discussed [on Matrix](https://matrix.to/#/!kjdutkOsheZdjqYmqp:nixos.org/$GCaAXJ7qLyJHFdCNOhANg71BCSxs0ytcRNqwIibj2wE?via=nixos.org&via=matrix.org&via=tchncs.de). Main points:
- This then also requires `rm -rf base` again, kind of annoying
- @JohnRTitor had the idea of turning eval and Nixpkgs-vet to a reusable workflow and call it from a bigger/main workflow, to explore in the future
- For now we can just use reusable workflows, it's not too much extra noise and we can always change it
