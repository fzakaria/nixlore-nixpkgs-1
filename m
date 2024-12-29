From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ghostty: add nixos tests, add build options, fix x11 backend
Date: Sun, 29 Dec 2024 04:10:39 +0000
Message-ID: <368726.rc1899058430@nixpkgs.nixlore.dev>
In-Reply-To: <368726.rc1898864021@nixpkgs.nixlore.dev>
References: <368726@nixpkgs.nixlore.dev> <368726.rc1898864021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368726#discussion_r1899058430
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/ghostty/package.nix b/pkgs/by-name/gh/ghostty/package.nix
> @@ -1,153 +1,226 @@
> [...]
>  
>    zigCheckFlags = finalAttrs.zigBuildFlags;
>  
> -  outputs = [
> -    "out"
> -    "terminfo"
> -    "shell_integration"
> -    "vim"

You'll get the `/share/vim/vim-files/*` output from the build regardless of whether you want them or not. (along with several other integrations that work off of `$out/share`). This is much simpler to maintain than a parallel derivation. (or a derivation that exists only to move the set of folders under `vim-files` to the root of the derivation)

Have a look inside $out/share one your system, all kinds of extra integrations 'just work' in nixos because the ghosttys default build puts things there. Indeed neovim is happy to just pull the plugin from `share/nvim/site...` and uses the exact same files.
