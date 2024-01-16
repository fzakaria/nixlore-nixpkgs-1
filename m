From: "michaelgrahamevans" <michaelgrahamevans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ci: Check if all nix files are parseable
Date: Tue, 16 Jan 2024 17:42:04 +0000
Message-ID: <279892.rc1453763362@nixpkgs.nixlore.dev>
In-Reply-To: <279892.patch.d722b456e808@nixpkgs.nixlore.dev>
References: <279892@nixpkgs.nixlore.dev> <279892.patch.d722b456e808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279892#discussion_r1453763362
X-GitHub-Login: michaelgrahamevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/nix-parse.yml b/.github/workflows/nix-parse.yml
> @@ -0,0 +1,40 @@
> [...]
> +    steps:
> +    - name: Get list of changed files from PR
> +      env:
> +        GITHUB_TOKEN: ${{ secrets.GITHUB_TOKEN }}
> +      run: |
> +        gh api \
> +          repos/NixOS/nixpkgs/pulls/${{github.event.number}}/files --paginate \
> +          | jq '.[] | select(.status != "removed" and (.filename | endswith(".nix"))) | .filename' \

Should we get raw strings from jq with `--raw-output` to remove the JSON quotes surrounding the file paths?
