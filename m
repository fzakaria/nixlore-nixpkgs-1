From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Alternate more flexible code owners mechanism, soon to avoid mass pings
Date: Mon, 07 Oct 2024 15:58:56 +0000
Message-ID: <336261.rc1790493253@nixpkgs.nixlore.dev>
In-Reply-To: <336261.patch.87a2986c1ab8@nixpkgs.nixlore.dev>
References: <336261@nixpkgs.nixlore.dev> <336261.patch.87a2986c1ab8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336261#discussion_r1790493253
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/codeowners.yml b/.github/workflows/codeowners.yml
> @@ -0,0 +1,88 @@
> [...]
> +    - name: Validate codeowners
> +      run: result/bin/codeowners-validator
> +      env:
> +        OWNERS_FILE: pr/${{ env.OWNERS_FILE }}
> +        GITHUB_ACCESS_TOKEN: ${{ steps.app-token.outputs.token }}
> +        REPOSITORY_PATH: pr
> +        OWNER_CHECKER_REPOSITORY: ${{ github.repository }}
> +        # Set this to "notowned,avoid-shadowing" to check that all files are owned by somebody

This is a nifty future tip.
