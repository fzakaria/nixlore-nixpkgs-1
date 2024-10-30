From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rockbox-utility: 1.4.1 -> 1.5.1
Date: Wed, 30 Oct 2024 08:56:08 +0000
Message-ID: <352122.rc1822151639@nixpkgs.nixlore.dev>
In-Reply-To: <352122.patch.7d430d1b56b0@nixpkgs.nixlore.dev>
References: <352122@nixpkgs.nixlore.dev> <352122.patch.7d430d1b56b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352122#discussion_r1822151639
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/rockbox-utility/package.nix b/pkgs/by-name/ro/rockbox-utility/package.nix
> @@ -1,74 +1,56 @@
> [...]
> -  #   ld: libmkimxboot.a(elf.c.o):utils/imxtools/sbtools/misc.h:43: multiple definition of `g_nr_keys';
> -  #     libmkimxboot.a(mkimxboot.c.o):utils/imxtools/sbtools/misc.h:43: first defined here
> -  # TODO: try to remove with 1.5.1 update.
> -  env.NIX_CFLAGS_COMPILE = "-fcommon";
> +  preConfigure = "cd utils";
>  
>    installPhase = ''
> -    runHook preInstall

This line should be kept.
