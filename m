From: "onemoresuza" <onemoresuza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] repgrep: 0.14.3 -> 0.15.0
Date: Fri, 29 Dec 2023 11:16:39 +0000
Message-ID: <277424.rc1438157472@nixpkgs.nixlore.dev>
In-Reply-To: <277424.rc1437989429@nixpkgs.nixlore.dev>
References: <277424@nixpkgs.nixlore.dev> <277424.rc1437989429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277424#discussion_r1438157472
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/repgrep/default.nix b/pkgs/tools/text/repgrep/default.nix
> @@ -32,8 +32,13 @@ rustPlatform.buildRustPackage rec {
>  
>      pushd "$(dirname "$(find -path '**/repgrep-stamp' | head -n 1)")"
>      installManPage rgr.1
> -    installShellCompletion rgr.{bash,fish} _rgr
>      popd
> +
> +    # As it can be seen here: https://github.com/acheronfail/repgrep/blob/0.15.0/.github/workflows/release.yml#L206, the completions are just the same as ripgrep

`ripgrep` also uses [`installShellCompletion --cmd`](https://github.com/NixOS/nixpkgs/blob/73365029fd28c80c84f5425d0d6f6387c1faff08/pkgs/tools/text/ripgrep/default.nix#L37). The options I see to avoid cross-compilation issues are:

1. Adding `buildPackages` as a pattern and run `ripgrep` with `${stdenv.hostPlatform.emulator buildPackages}`; or
2. Make the shell completion optional with `lib.strings.optionalString`, giving `(stdenv.hostPlatform.canExecute stdenv.buildPlatform)` as its condition.
