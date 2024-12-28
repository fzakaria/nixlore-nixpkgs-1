From: "jcollie" <jcollie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ghostty: add nixos tests, add build options, fix x11 backend
Date: Sat, 28 Dec 2024 16:03:33 +0000
Message-ID: <368726.rc1898946513@nixpkgs.nixlore.dev>
In-Reply-To: <368726.rc1898916954@nixpkgs.nixlore.dev>
References: <368726@nixpkgs.nixlore.dev> <368726.rc1898916954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368726#discussion_r1898946513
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

Ghostty expects `$out/share` to look a certain way with all of the files that it installed. Adding the symlink will keep Ghostty happy. In particular, Ghostty uses the presence of a file in `$out/share/terminfo` to find it's resources directory.

https://github.com/ghostty-org/ghostty/blob/6cbd69da7839260508466f9dfb2bc0c0fbb43991/src/os/resourcesdir.zig#L11-L52
