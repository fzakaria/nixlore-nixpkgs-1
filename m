From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deno: enable tests
Date: Wed, 12 Mar 2025 19:47:56 +0000
Message-ID: <384838.rc1992192963@nixpkgs.nixlore.dev>
In-Reply-To: <384838.patch.1161ba59a7be@nixpkgs.nixlore.dev>
References: <384838@nixpkgs.nixlore.dev> <384838.patch.1161ba59a7be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384838#discussion_r1992192963
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deno/package.nix b/pkgs/by-name/de/deno/package.nix
> @@ -57,28 +77,88 @@ rustPlatform.buildRustPackage rec {
> [...]
>  
> -  # Tests have some inconsistencies between runs with output integration tests
> -  # Skipping until resolved
> -  doCheck = false;
> +  preCheck =
> +    ''
> +      # Integration tests need a writable home dir
> +      export HOME=$(mktemp -d)

Might want to cleanup `$HOME` and unset the var in `postCheck`. Not a major blocker
