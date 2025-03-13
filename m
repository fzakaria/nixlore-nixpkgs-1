From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deno: enable tests
Date: Thu, 13 Mar 2025 00:34:56 +0000
Message-ID: <384838.rc1992478435@nixpkgs.nixlore.dev>
In-Reply-To: <384838.rc1992192963@nixpkgs.nixlore.dev>
References: <384838@nixpkgs.nixlore.dev> <384838.rc1992192963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384838#discussion_r1992478435
X-GitHub-Login: isabelroses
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

On the same note it maybe preferable to add `writableTmpDirAsHomeHook` as a `nativeBuildInput` instead
