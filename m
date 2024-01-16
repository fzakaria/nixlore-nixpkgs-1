From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci: Fix nix-parse workflow
Date: Tue, 16 Jan 2024 17:49:24 +0000
Message-ID: <281366.rc1453771267@nixpkgs.nixlore.dev>
In-Reply-To: <281366.patch.2ccf45ee95e4@nixpkgs.nixlore.dev>
References: <281366@nixpkgs.nixlore.dev> <281366.patch.2ccf45ee95e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281366#discussion_r1453771267
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/nix-parse.yml b/.github/workflows/nix-parse.yml
> @@ -19,7 +19,7 @@ jobs:
>        run: |
>          gh api \
>            repos/NixOS/nixpkgs/pulls/${{github.event.number}}/files --paginate \
> -          | jq '.[] | select(.status != "removed" and (.filename | endswith(".nix"))) | .filename' \
> +          | jq -r '.[] | select(.status != "removed" and (.filename | endswith(".nix"))) | .filename' \

maybe `--raw-output` to match the `--paginate` used for the `gh` command?
