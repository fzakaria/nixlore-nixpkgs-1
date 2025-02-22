From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/eval: Only request maintainer reviews if github.repository_owner is NixOS
Date: Sat, 22 Feb 2025 13:39:18 +0000
Message-ID: <384244.rc1966517709@nixpkgs.nixlore.dev>
In-Reply-To: <384244.patch.acd6cfb7660d@nixpkgs.nixlore.dev>
References: <384244@nixpkgs.nixlore.dev> <384244.patch.acd6cfb7660d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384244#discussion_r1966517709
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/eval.yml b/.github/workflows/eval.yml
> @@ -243,6 +243,7 @@ jobs:
>        # Can't use the token received from permissions above, because it can't get enough permissions
>        - uses: actions/create-github-app-token@0d564482f06ca65fa9e77e2510873638c82206f2 # v1.11.5
>          id: app-token
> +        if: github.repository_owner == 'NixOS'

It would be better to condition this on the presence of the `OWNER_APP_ID` var. Otherwise it's impossible to even *test* those workflows in your fork, even if you have the app set up.
