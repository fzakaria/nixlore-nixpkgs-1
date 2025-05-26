From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-sso-cli: enable postInstall of shell completions
Date: Mon, 26 May 2025 12:23:50 +0000
Message-ID: <410652.rc2107226929@nixpkgs.nixlore.dev>
In-Reply-To: <410652.patch.45c1a1d1e044@nixpkgs.nixlore.dev>
References: <410652@nixpkgs.nixlore.dev> <410652.patch.45c1a1d1e044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410652#discussion_r2107226929
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/aw/aws-sso-cli/package.nix b/pkgs/by-name/aw/aws-sso-cli/package.nix
> @@ -29,6 +33,11 @@ buildGoModule rec {
> [...]
>      wrapProgram $out/bin/aws-sso \
>        --suffix PATH : ${lib.makeBinPath [ xdg-utils ]}
> +
> +    installShellCompletion --cmd aws-sso \
> +      --bash <($out/bin/aws-sso setup completions --source --shell=bash) \
> +      --fish <($out/bin/aws-sso setup completions --source --shell=fish) \
> +      --zsh <($out/bin/aws-sso setup completions --source --shell=zsh)
>    '';

```suggestion
  '' + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
    installShellCompletion --cmd aws-sso \
      --bash <($out/bin/aws-sso setup completions --source --shell=bash) \
      --fish <($out/bin/aws-sso setup completions --source --shell=fish) \
      --zsh <($out/bin/aws-sso setup completions --source --shell=zsh)
  '';
```
https://github.com/NixOS/nixpkgs/issues/308283
