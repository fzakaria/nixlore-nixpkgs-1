From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Alternate more flexible code owners mechanism, soon to avoid mass pings
Date: Mon, 07 Oct 2024 16:04:51 +0000
Message-ID: <336261.rc1790503480@nixpkgs.nixlore.dev>
In-Reply-To: <336261.patch.87a2986c1ab8@nixpkgs.nixlore.dev>
References: <336261@nixpkgs.nixlore.dev> <336261.patch.87a2986c1ab8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336261#discussion_r1790503480
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/codeowners.yml b/.github/workflows/codeowners.yml
> @@ -0,0 +1,88 @@
> [...]
> +    runs-on: ubuntu-latest
> +    # Don't trigger on draft PRs
> +    if: ${{ ! github.event.pull_request.draft }}
> +    steps:
> +    - uses: cachix/install-nix-action@9f70348d77d0422624097c4b7a75563948901306 # v29
> +
> +    # Important: Because we use pull_request_target, this checks out the base branch of the PR, not the PR head.
> +    # This is intentional, because we need to request the review of owners as declared in the base branch.

It's really confusing that this is the default behavior!
