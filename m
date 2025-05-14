From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ci/eval/release-checks: init
Date: Wed, 14 May 2025 21:41:51 +0000
Message-ID: <406825.rc2089796357@nixpkgs.nixlore.dev>
In-Reply-To: <406825.rc2089774178@nixpkgs.nixlore.dev>
References: <406825@nixpkgs.nixlore.dev> <406825.rc2089774178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406825#discussion_r2089796357
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/release-checks.yml b/.github/workflows/release-checks.yml
> @@ -0,0 +1,157 @@
> [...]
> +        uses: cachix/install-nix-action@526118121621777ccd86f79b04685a9319637641 # v31
> +        with:
> +          extra_nix_config: sandbox = true
> +
> +      - name: Get first eval run id
> +        id: targetRunId
> +        run: |
> +          # Get the latest eval.yml workflow run for the head commit

Ah, seems that `github.sha` *isn't* what I want for the PR case, let me see what would be.
