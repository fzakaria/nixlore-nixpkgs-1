From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/check-nix-format.yml: pin nixpkgs (fix staging)
Date: Wed, 03 Apr 2024 19:46:54 +0000
Message-ID: <301310.rc1550354206@nixpkgs.nixlore.dev>
In-Reply-To: <301310.rc1550335280@nixpkgs.nixlore.dev>
References: <301310@nixpkgs.nixlore.dev> <301310.rc1550335280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301310#discussion_r1550354206
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/check-nix-format.yml b/.github/workflows/check-nix-format.yml
> @@ -23,8 +23,11 @@ jobs:
>          with:
>            # explicitly enable sandbox
>            extra_nix_config: sandbox = true
> +          # fix a commit from nixpkgs-unstable to avoid e.g. building nixfmt
> +          # from staging
> +          nix_path: nixpkgs=https://github.com/NixOS/nixpkgs/archive/4b455dc2048f73a79eb3713f342369ff58f93e0b.tar.gz

We can't do that because it means that CI will suddenly break when the channel updates with a new version of nixfmt, with any sort of formatting changes.
