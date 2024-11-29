From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/check-shell: only run if `shell.nix` or `./ci/**` is changed
Date: Fri, 29 Nov 2024 23:05:03 +0000
Message-ID: <360249.rc1863984209@nixpkgs.nixlore.dev>
In-Reply-To: <360249.patch.cb016f116bf8@nixpkgs.nixlore.dev>
References: <360249@nixpkgs.nixlore.dev> <360249.patch.cb016f116bf8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360249#discussion_r1863984209
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/check-shell.yml b/.github/workflows/check-shell.yml
> @@ -2,6 +2,9 @@ name: "Check shell"
>  
>  on:
>    pull_request_target:
> +    paths:
> +      - 'shell.nix'
> +      - './ci/**'

```suggestion
      - 'ci/**'
```

All examples here do not include `./`
https://docs.github.com/en/actions/writing-workflows/workflow-syntax-for-github-actions#filter-pattern-cheat-sheet
