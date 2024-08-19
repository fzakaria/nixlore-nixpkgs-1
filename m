From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnumake: do not use MAKE_CXX
Date: Mon, 19 Aug 2024 00:20:04 +0000
Message-ID: <314716.rc1721097419@nixpkgs.nixlore.dev>
In-Reply-To: <314716.patch.5fec23489572@nixpkgs.nixlore.dev>
References: <314716@nixpkgs.nixlore.dev> <314716.patch.5fec23489572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314716#discussion_r1721097419
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/gnumake/patches/0002-Remove-impure-dirs.patch b/pkgs/development/tools/build-managers/gnumake/patches/0002-Remove-impure-dirs.patch
> @@ -1,20 +1,24 @@
> [...]
>  Date: Sat, 24 Apr 2021 10:20:16 +0200
> -Subject: [PATCH 2/2] remove impure dirs
> +Subject: [PATCH 2/3] Remove impure dirs
> 
> +Purity: don't look for library dependencies (of the form `-lfoo') in
> +/lib and /usr/lib. It's a stupid feature anyway. Likewise, when
> +searching for included Makefiles, don't look in /usr/include and
> +friends.

This was taken from the comment in the Nix file (and I appreciate it here!)
