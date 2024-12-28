From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ghostty: add nixos tests, add build options, fix x11 backend
Date: Sat, 28 Dec 2024 18:00:25 +0000
Message-ID: <368726.rc1898959554@nixpkgs.nixlore.dev>
In-Reply-To: <368726.rc1898917227@nixpkgs.nixlore.dev>
References: <368726@nixpkgs.nixlore.dev> <368726.rc1898917227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368726#discussion_r1898959554
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/ghostty/package.nix b/pkgs/by-name/gh/ghostty/package.nix
> @@ -109,27 +111,25 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    mv "$out/share/ghostty/shell-integration" "$shell_integration/shell-integration"
> -    ln -sf "$shell_integration/shell-integration" "$out/share/ghostty/shell-integration"
> -
> -    mv "$out/share/vim/vimfiles" "$vim"
> -    ln -sf "$vim" "$out/share/vim/vimfiles"
> +    mv $out/share/vim/vimfiles $vim
> +    rmdir $out/share/vim
> +    ln -s $vim $out/share/vim-plugins

Why? `programs.vim` in NixOS already add `share/vim-plugins` to `environment.pathsToLink` and using the `vim` output with home-manager's `programs.vim.plugins` will work as expected. Installing the plugin to the top-level will do nothing AFAIK
