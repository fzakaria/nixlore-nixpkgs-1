From: "triarius" <triarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Install app on macOS for neovide
Date: Mon, 17 Jun 2024 13:45:40 +0000
Message-ID: <319061.rc1642844226@nixpkgs.nixlore.dev>
In-Reply-To: <319061.rc1637475068@nixpkgs.nixlore.dev>
References: <319061@nixpkgs.nixlore.dev> <319061.rc1637475068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319061#discussion_r1642844226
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

Specifically, [this](https://github.com/NixOS/nixpkgs/pull/319061#pullrequestreview-2110944294):

> The app does not run properly on aarch64-darwin - I would be expect it to be wrapped so neovim is added to its PATH?

But I see now that you both agree that it should use a neovim from the environment. So I've removed it.
