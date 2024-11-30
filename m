From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/check-shell: only run if `shell.nix` or `./ci/**` is changed
Date: Sat, 30 Nov 2024 02:30:44 +0000
Message-ID: <360249.rc1864050004@nixpkgs.nixlore.dev>
In-Reply-To: <360249.rc1863984209@nixpkgs.nixlore.dev>
References: <360249@nixpkgs.nixlore.dev> <360249.rc1863984209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360249#discussion_r1864050004
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/check-shell.yml b/.github/workflows/check-shell.yml
> @@ -2,6 +2,9 @@ name: "Check shell"
>  
>  on:
>    pull_request_target:
> +    paths:
> +      - 'shell.nix'
> +      - './ci/**'

`./ci/**` does not work in practice.

I opened 2 PRs in my own nixpkgs fork.

1) Edit `shell.nix`: https://github.com/azuwis/nixpkgs/pull/1

2) Edit `ci/default.nix` https://github.com/azuwis/nixpkgs/pull/2

You can see in https://github.com/azuwis/nixpkgs/actions/workflows/check-shell.yml that only https://github.com/azuwis/nixpkgs/pull/1 trigger the `check-shell` workflow.
