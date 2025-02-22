From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/eval: Only request maintainer reviews if github.repository_owner is NixOS
Date: Sat, 22 Feb 2025 13:38:40 +0000
Message-ID: <384244.rc1966517612@nixpkgs.nixlore.dev>
In-Reply-To: <384244.patch.acd6cfb7660d@nixpkgs.nixlore.dev>
References: <384244@nixpkgs.nixlore.dev> <384244.patch.acd6cfb7660d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384244#discussion_r1966517612
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/eval.yml b/.github/workflows/eval.yml
> @@ -323,6 +324,7 @@ jobs:
>            NUMBER: ${{ github.event.number }}
>  
>        - name: Requesting maintainer reviews
> +        if: github.repository_owner == 'NixOS'

This condition should be based on the conclusion of the app-token step. Maybe just:

```suggestion
        if: steps.app-token.outputs.token
```

Or something like that.
