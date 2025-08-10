From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] actions/get-merge-commit: checkout trusted/untrusted as worktrees
Date: Sun, 10 Aug 2025 14:21:16 +0000
Message-ID: <419666.rc2265306314@nixpkgs.nixlore.dev>
In-Reply-To: <419666.patch.9be7a9fd1b9b@nixpkgs.nixlore.dev>
References: <419666@nixpkgs.nixlore.dev> <419666.patch.9be7a9fd1b9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419666#discussion_r2265306314
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/actions/get-merge-commit/action.yml b/.github/actions/get-merge-commit/action.yml
> @@ -80,16 +80,15 @@ runs:
> [...]
> -      with:
> -        ref: ${{ inputs.targetSha || steps.commits.outputs.targetSha }}
> -        path: trusted
> +      shell: bash
> +      run: |
> +        git fetch --depth 1 origin ${{ inputs.targetSha || steps.commits.outputs.targetSha }}
> +        git worktree add trusted ${{ inputs.targetSha || steps.commits.outputs.targetSha }}
> +        git -C trusted sparse-checkout disable

My earlier experiments where without disabling the sparse-checkout. I did some measurements as part of #432516. Turns out that once done correctly, this worktree approach is actually slower than a regular checkout.
