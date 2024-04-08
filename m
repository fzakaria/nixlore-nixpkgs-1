From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] busybox: Set shellPath up so that ash can be a login shell
Date: Mon, 08 Apr 2024 16:27:44 +0000
Message-ID: <296189.rc1556116955@nixpkgs.nixlore.dev>
In-Reply-To: <296189.patch.a7c88406a6ae@nixpkgs.nixlore.dev>
References: <296189@nixpkgs.nixlore.dev> <296189.patch.a7c88406a6ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296189#discussion_r1556116955
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/busybox/default.nix b/pkgs/os-specific/linux/busybox/default.nix
> @@ -159,6 +159,8 @@ stdenv.mkDerivation rec {
>  
>    doCheck = false; # tries to access the net
>  
> +  passthru.shellPath = "/bin/ash";

I think the relevant links are to [`toShellPath`](https://github.com/NixOS/nixpkgs/blob/0fcbda8294f9de3bbfe44ffc9d4c113895efa816/nixos/lib/utils.nix#L112) and [`shellPackage`](https://github.com/NixOS/nixpkgs/blob/0fcbda8294f9de3bbfe44ffc9d4c113895efa816/lib/types.nix#L514); correct me if I'm wrong.
