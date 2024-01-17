From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-by-name/run-local.sh: Make it usable for non-CI platforms
Date: Wed, 17 Jan 2024 20:35:08 +0000
Message-ID: <281407.rc1456450349@nixpkgs.nixlore.dev>
In-Reply-To: <281407.patch.9da57b5bd370@nixpkgs.nixlore.dev>
References: <281407@nixpkgs.nixlore.dev> <281407.patch.9da57b5bd370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281407#discussion_r1456450349
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/check-by-name.yml b/.github/workflows/check-by-name.yml
> @@ -91,8 +91,12 @@ jobs:
> [...]
>            echo "base=$base" >> "$GITHUB_ENV"
>        - uses: cachix/install-nix-action@7ac1ec25491415c381d9b62f0657c7a028df52a7 # v24
> -      - name: Fetching the tool
> -        run: pkgs/test/nixpkgs-check-by-name/scripts/fetch-pinned-tool.sh result
> +      - name: Fetching the pinned tool
> +        run: |
> +          # Get the direct /nix/store path from the pin to avoid having to evaluate Nixpkgs
> +          toolPath=$(jq -r .ci-path pkgs/test/nixpkgs-check-by-name/scripts/pinned-tool.json)

Should've tested this in a separate repository. This broke CI on master very briefly before I fixed it with https://github.com/NixOS/nixpkgs/pull/281412. Only two PRs were affected:
- https://github.com/NixOS/nixpkgs/pull/281621#issuecomment-1896641435
- https://github.com/NixOS/nixpkgs/pull/281622#issuecomment-1896643055
