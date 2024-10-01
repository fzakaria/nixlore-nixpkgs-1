From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] brasero: rename brasero-original to brasero-unwrapped; rhythmbox: use brasero-unwrapped instead of brasero
Date: Tue, 01 Oct 2024 12:11:16 +0000
Message-ID: <345381.rc1782655794@nixpkgs.nixlore.dev>
In-Reply-To: <345381.rc1782356815@nixpkgs.nixlore.dev>
References: <345381@nixpkgs.nixlore.dev> <345381.rc1782356815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345381#discussion_r1782655794
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/cd-dvd/brasero/wrapper.nix b/pkgs/tools/cd-dvd/brasero/wrapper.nix
> @@ -14,5 +14,8 @@ in symlinkJoin {
>        --prefix LD_PRELOAD : ${lib.makeLibraryPath [ libdvdcss ]}/libdvdcss.so
>    '';
>  
> -  inherit (brasero-original) meta;
> +  meta = brasero-unwrapped.meta // {
> +    # - cdrtools is non-redistributable when mixed with GPL code

The comment here is inaccurate. The problem is that `cdrtools` is itself a combination of GPL and CDDL code.

I agree that we should keep `libdvdcss` and just drop `cdrtools` if possible (most distributions don’t even package `cdrtools` and we probably shouldn’t bother either).
