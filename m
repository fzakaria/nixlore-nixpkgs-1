From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cargo-make: 0.37.23 -> 0.37.24
Date: Sat, 18 Jan 2025 18:35:59 +0000
Message-ID: <374845.rc1921127408@nixpkgs.nixlore.dev>
In-Reply-To: <374845.patch.901aa054a8a3@nixpkgs.nixlore.dev>
References: <374845@nixpkgs.nixlore.dev> <374845.patch.901aa054a8a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374845#discussion_r1921127408
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-make/package.nix b/pkgs/by-name/ca/cargo-make/package.nix
> @@ -37,16 +39,31 @@ rustPlatform.buildRustPackage rec {
> [...]
> +    ''
> +      installShellCompletion extra/shell/*.bash
> +    ''
> +    + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
> +      export HOME=$(mktemp -d)
> +      $out/bin/cargo-make make --completion zsh
> +      installShellCompletion --cmd cargo-make --zsh "$HOME/.zfunc/_cargo-make"
> +    '';

I'll omit this change because I don't have confidence around that. https://github.com/sagiegurari/cargo-make/pull/1218#issuecomment-2599822933
