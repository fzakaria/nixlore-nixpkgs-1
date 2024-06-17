From: "triarius" <triarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Install app on macOS for neovide
Date: Mon, 17 Jun 2024 13:42:48 +0000
Message-ID: <319061.rc1642840282@nixpkgs.nixlore.dev>
In-Reply-To: <319061.rc1637475068@nixpkgs.nixlore.dev>
References: <319061@nixpkgs.nixlore.dev> <319061.rc1637475068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319061#discussion_r1642840282
X-GitHub-Login: triarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/neovide/package.nix b/pkgs/by-name/ne/neovide/package.nix
> @@ -94,9 +94,14 @@ rustPlatform.buildRustPackage.override { stdenv = clangStdenv; } rec {
>  
>        wrapProgram $out/bin/neovide \
>          --prefix LD_LIBRARY_PATH : ${libPath}
> +        --prefix PATH : ${lib.makeBinPath [ neovim python3 ]}

I've removed them. I only put them in because it was not working for @matteo-pacini, presumably because there, it was run in an environment with no neovim install.
