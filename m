From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ast-grep: remove emulator support
Date: Fri, 23 May 2025 02:33:38 +0000
Message-ID: <408028.rc2103684919@nixpkgs.nixlore.dev>
In-Reply-To: <408028.patch.13f585c5a606@nixpkgs.nixlore.dev>
References: <408028@nixpkgs.nixlore.dev> <408028.patch.13f585c5a606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408028#discussion_r2103684919
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/ast-grep/package.nix b/pkgs/by-name/as/ast-grep/package.nix
> @@ -35,23 +34,19 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> -        --bash <(${emulator} $out/bin/ast-grep completions bash) \
> -        --fish <(${emulator} $out/bin/ast-grep completions fish) \
> -        --zsh <(${emulator} $out/bin/ast-grep completions zsh)
> +        --bash <($out/bin/ast-grep completions bash) \
> +        --fish <($out/bin/ast-grep completions fish) \
> +        --zsh <($out/bin/ast-grep completions zsh)
>      ''
>      + lib.optionalString enableLegacySg ''

```suggestion
      ${lib.optionalString enableLegacySg ''
```
