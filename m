From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ci: Check if all nix files are parseable
Date: Wed, 10 Jan 2024 08:30:54 +0000
Message-ID: <279892.rc1447038856@nixpkgs.nixlore.dev>
In-Reply-To: <279892.patch.d722b456e808@nixpkgs.nixlore.dev>
References: <279892@nixpkgs.nixlore.dev> <279892.patch.d722b456e808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279892#discussion_r1447038856
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/nix-parse.yml b/.github/workflows/nix-parse.yml
> @@ -0,0 +1,35 @@
> [...]
> +      env:
> +        GITHUB_TOKEN: ${{ secrets.GITHUB_TOKEN }}
> +      run: |
> +        gh api \
> +          repos/NixOS/nixpkgs/pulls/${{github.event.number}}/files --paginate \
> +          | jq '.[] | select(.status != "removed") | .filename' \
> +          > "$HOME/changed_files"
> +    - uses: actions/checkout@b4ffde65f46336ab88eb53be808477a3936bae11 # v4.1.1

Nit (Minor optimization): Using https://docs.github.com/en/actions/using-jobs/defining-outputs-for-jobs job output it would be possible to skip the rest of the CI if no nix file changed (list is empty)
