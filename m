From: "jcollie" <jcollie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ghostty: add nixos tests, add build options, fix x11 backend
Date: Sat, 28 Dec 2024 14:49:45 +0000
Message-ID: <368726.rc1898916954@nixpkgs.nixlore.dev>
In-Reply-To: <368726.patch.f4d4b224a966@nixpkgs.nixlore.dev>
References: <368726@nixpkgs.nixlore.dev> <368726.patch.f4d4b224a966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368726#discussion_r1898916954
X-GitHub-Login: jcollie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/ghostty/package.nix b/pkgs/by-name/gh/ghostty/package.nix
> @@ -109,27 +111,25 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  #
> +  # Make a `vim` plugin output, and link it back at `$out/share/vim-plugins`
> +  # for the `programs.vim` module
>    postInstall = ''
> -    mkdir -p "$terminfo/share"
> -    mv "$out/share/terminfo" "$terminfo/share/terminfo"
> -    ln -sf "$terminfo/share/terminfo" "$out/share/terminfo"
> +    moveToOutput share/terminfo $terminfo

`moveToOutput` does not create a symbolic link from the old location to the new location.
