From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruff: Build as a standalone without Python
Date: Tue, 24 Dec 2024 03:25:15 +0000
Message-ID: <358029.rc1896334268@nixpkgs.nixlore.dev>
In-Reply-To: <358029.rc1896281182@nixpkgs.nixlore.dev>
References: <358029@nixpkgs.nixlore.dev> <358029.rc1896281182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358029#discussion_r1896334268
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/ruff/package.nix b/pkgs/by-name/ru/ruff/package.nix
> @@ -39,38 +33,25 @@ python3Packages.buildPythonPackage rec {
> [...]
> -    ''
> -    + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
> -      installShellCompletion --cmd ruff \
> -        --bash <($bin/bin/ruff generate-shell-completion bash) \
> -        --fish <($bin/bin/ruff generate-shell-completion fish) \
> -        --zsh <($bin/bin/ruff generate-shell-completion zsh)
> -    '';
> +  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''

Almost, you don't need `stdenv.buildPlatform.canExecute` as a condition for it. You can look at how other packages do it.
