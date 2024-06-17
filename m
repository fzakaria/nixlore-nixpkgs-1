From: "triarius" <triarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Install app on macOS for neovide
Date: Mon, 17 Jun 2024 13:47:56 +0000
Message-ID: <319061.rc1642847615@nixpkgs.nixlore.dev>
In-Reply-To: <319061.rc1637475526@nixpkgs.nixlore.dev>
References: <319061@nixpkgs.nixlore.dev> <319061.rc1637475526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319061#discussion_r1642847615
X-GitHub-Login: triarius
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

My mistake, I misinterpreted [this comment](https://github.com/NixOS/nixpkgs/pull/319061#pullrequestreview-2110944294) to mean I was not using the wrapped executable in the .app bundle. I then I thought `.neovide-wrapped` would be the wrapped one, as its name suggested. But I see now, by inspecting the `neovide` executable, that it's just a script that execs `.neovim-wrapped`. Hence, it is the wrapper for `.neovide-wrapped`.
