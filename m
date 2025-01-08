From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/periodic-merges: use nix-backport app's token when merging
Date: Wed, 08 Jan 2025 09:23:07 +0000
Message-ID: <372041.rc1906867699@nixpkgs.nixlore.dev>
In-Reply-To: <372041.rc1906771307@nixpkgs.nixlore.dev>
References: <372041@nixpkgs.nixlore.dev> <372041.rc1906771307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372041#discussion_r1906867699
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/periodic-merge-haskell-updates.yml b/.github/workflows/periodic-merge-haskell-updates.yml
> @@ -22,13 +22,19 @@ permissions:
> [...]
>      steps:
> +      # Use a GitHub App to create the PR so that CI gets triggered
> +      # The App is scoped to Repository > Contents and Pull Requests: write for Nixpkgs
> +      # Same app as in backport.yml
> +      - uses: actions/create-github-app-token@c1a285145b9d317df6ced56c09f525b5c2b6f755 # v1.11.1
> +        id: app-token
> +        with:
> +          app-id: ${{ vars.BACKPORT_APP_ID }}

Agreed. Let's set it to something generic and I will update the variable here.

Instead of `nix-backports`, can we use `nixpkgs-ci`?
