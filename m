From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Install app on macOS for neovide
Date: Thu, 13 Jun 2024 03:54:44 +0000
Message-ID: <319061.rc1637475526@nixpkgs.nixlore.dev>
In-Reply-To: <319061.patch.ded9632c61e3@nixpkgs.nixlore.dev>
References: <319061@nixpkgs.nixlore.dev> <319061.patch.ded9632c61e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319061#discussion_r1637475526
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/neovide/package.nix b/pkgs/by-name/ne/neovide/package.nix
> @@ -94,9 +94,14 @@ rustPlatform.buildRustPackage.override { stdenv = clangStdenv; } rec {
> [...]
> +        --prefix PATH : ${lib.makeBinPath [ neovim python3 ]}
>      '';
>  
> -  postInstall = ''
> +  postInstall = if stdenv.isDarwin then ''
> +    mkdir -p $out/Applications
> +    cp -r extra/osx/Neovide.app $out/Applications
> +    ln -s $out/bin/.neovide-wrapped $out/Applications/Neovide.app/Contents/MacOS/neovide

You created a wrapped neovide, but you use the unwrapped one, why?
