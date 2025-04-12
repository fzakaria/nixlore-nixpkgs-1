From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/workflows/nix-parse-v2: also check parseability with Nix 2.3
Date: Sat, 12 Apr 2025 12:27:53 +0000
Message-ID: <398122.rc2040647304@nixpkgs.nixlore.dev>
In-Reply-To: <398122.patch.1b89848028a2@nixpkgs.nixlore.dev>
References: <398122@nixpkgs.nixlore.dev> <398122.patch.1b89848028a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398122#discussion_r2040647304
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/nix-parse-v2.yml b/.github/workflows/nix-parse-v2.yml
> @@ -10,10 +10,17 @@ jobs:
>      uses: ./.github/workflows/get-merge-commit.yml
>  
>    tests:
> -    name: nix-files-parseable-check
> +    name: ${{ format('nix-files-parseable-check ({0})', matrix.nix_version.name) }}

```suggestion
    name: nix-files-parseable-check (${{ matrix.nix_version.name }})
```

This should be the same.
