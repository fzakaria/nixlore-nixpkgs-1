From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Install app on macOS for neovide
Date: Tue, 11 Jun 2024 16:21:44 +0000
Message-ID: <319061.rc1635165348@nixpkgs.nixlore.dev>
In-Reply-To: <319061.patch.ded9632c61e3@nixpkgs.nixlore.dev>
References: <319061@nixpkgs.nixlore.dev> <319061.patch.ded9632c61e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319061#discussion_r1635165348
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/neovide/package.nix b/pkgs/by-name/ne/neovide/package.nix
> @@ -96,7 +96,11 @@ rustPlatform.buildRustPackage.override { stdenv = clangStdenv; } rec {
>          --prefix LD_LIBRARY_PATH : ${libPath}
>      '';
>  
> -  postInstall = ''
> +  postInstall = if stdenv.isDarwin then ''

```suggestion
  postInstall = lib.optionalString stdenv.isDarwin ''
```
