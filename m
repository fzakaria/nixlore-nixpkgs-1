From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] turborepo-remote-cache: init at 2.7.0
Date: Mon, 04 Aug 2025 20:55:22 +0000
Message-ID: <423686.rc2252565275@nixpkgs.nixlore.dev>
In-Reply-To: <423686.patch.86ddd02500ba@nixpkgs.nixlore.dev>
References: <423686@nixpkgs.nixlore.dev> <423686.patch.86ddd02500ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423686#discussion_r2252565275
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/turborepo-remote-cache/package.nix b/pkgs/by-name/tu/turborepo-remote-cache/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +  postPatch = ''
> +    # Replace build script to skip linting
> +    jq '.scripts.build = "tsc -p ./tsconfig.json"' package.json > package.json.tmp
> +    mv package.json.tmp package.json
> +
> +    # Remove prepare script since we don't need git hooks
> +    jq 'del(.scripts.prepare)' package.json > package.json.tmp
> +    mv package.json.tmp package.json

Nit: this can be simplified:

```suggestion
    jq
    moreutils
    makeWrapper
  ];

  postPatch = ''
    # Replace build script to skip linting
    jq '.scripts.build = "tsc -p ./tsconfig.json"' package.json | sponge package.json

    # Remove prepare script since we don't need git hooks
    jq 'del(.scripts.prepare)' package.json | sponge package.json
```
