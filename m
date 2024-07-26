From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/check-nixf-tidy.yml: init
Date: Fri, 26 Jul 2024 19:35:31 +0000
Message-ID: <330066.rc1693506355@nixpkgs.nixlore.dev>
In-Reply-To: <330066.patch.81755ffcdecd@nixpkgs.nixlore.dev>
References: <330066@nixpkgs.nixlore.dev> <330066.patch.81755ffcdecd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330066#discussion_r1693506355
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/check-nixf-tidy.yml b/.github/workflows/check-nixf-tidy.yml
> @@ -0,0 +1,97 @@
> [...]
> +          echo "baseRev=$baseRev" >> "$GITHUB_ENV"
> +          echo "base=$base" >> "$GITHUB_ENV"
> +      - name: Get Nixpkgs revision for nixf
> +        run: |
> +          # pin to a commit from nixpkgs-unstable to avoid e.g. building nixf
> +          # from staging
> +          # This should not be a URL, because it would allow PRs to run arbitrary code in CI!
> +          rev=$(jq -r .rev ci/pinned-nixpkgs.json)

^ here we are already using jq anyway.
