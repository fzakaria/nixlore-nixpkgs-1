From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Install app on macOS for neovide
Date: Tue, 11 Jun 2024 16:22:11 +0000
Message-ID: <319061.rc1635165933@nixpkgs.nixlore.dev>
In-Reply-To: <319061.patch.ded9632c61e3@nixpkgs.nixlore.dev>
References: <319061@nixpkgs.nixlore.dev> <319061.patch.ded9632c61e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319061#discussion_r1635165933
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/neovide/package.nix b/pkgs/by-name/ne/neovide/package.nix
> @@ -96,7 +96,11 @@ rustPlatform.buildRustPackage.override { stdenv = clangStdenv; } rec {
> [...]
>      '';
>  
> -  postInstall = ''
> +  postInstall = if stdenv.isDarwin then ''
> +    mkdir -p $out/Applications
> +    cp -r extra/osx/Neovide.app $out/Applications
> +    ln -s $out/bin $out/Applications/Neovide.app/Contents/MacOS
> +  '' else ''

```suggestion
  '' + lib.optionalString stdenv.isLinux ''
```
