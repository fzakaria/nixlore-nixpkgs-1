From: "jcollie" <jcollie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ghostty: add nixos tests, add build options, fix x11 backend
Date: Sat, 28 Dec 2024 14:46:07 +0000
Message-ID: <368726.rc1898916537@nixpkgs.nixlore.dev>
In-Reply-To: <368726.rc1898864021@nixpkgs.nixlore.dev>
References: <368726@nixpkgs.nixlore.dev> <368726.rc1898864021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368726#discussion_r1898916537
X-GitHub-Login: jcollie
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

The `shell_integration` and `vim` outputs need to be put back. They were split out so that these files can be installed on headless systems.
