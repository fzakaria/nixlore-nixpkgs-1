From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] owmods-cli: Add mono wrap and fix man pages install
Date: Wed, 20 Mar 2024 10:06:09 +0000
Message-ID: <294409.rc1531804212@nixpkgs.nixlore.dev>
In-Reply-To: <294409@nixpkgs.nixlore.dev>
References: <294409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294409#discussion_r1531804212
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/owmods-cli/default.nix b/pkgs/games/owmods-cli/default.nix
> @@ -44,9 +50,10 @@ rustPlatform.buildRustPackage rec {
> [...]
>    postInstall = ''
>      cargo xtask dist_cli
> -    installManPage man/man*/*
> +    installManPage dist/cli/man/*
>      installShellCompletion --cmd owmods \
> -      dist/cli/completions/owmods.{bash,fish,zsh}
> +    dist/cli/completions/owmods.{bash,fish,zsh}
> +    ${lib.optionalString wrapWithMono "wrapProgram $out/bin/${meta.mainProgram} --prefix PATH : '${mono}/bin'"}

```suggestion
      dist/cli/completions/owmods.{bash,fish,zsh}
  '' + lib.optionalString wrapWithMono ''
    wrapProgram $out/bin/${meta.mainProgram} --prefix PATH : '${mono}/bin'
```
