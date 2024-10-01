From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] brasero: rename brasero-original to brasero-unwrapped; rhythmbox: use brasero-unwrapped instead of brasero
Date: Tue, 01 Oct 2024 08:44:40 +0000
Message-ID: <345381.rc1782356815@nixpkgs.nixlore.dev>
In-Reply-To: <345381.patch.504c448b513b@nixpkgs.nixlore.dev>
References: <345381@nixpkgs.nixlore.dev> <345381.patch.504c448b513b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345381#discussion_r1782356815
X-GitHub-Login: flokli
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

Can we remove cdrtools from the wrapper entirely, assuming the libburn backend is sufficient (this is a question, not a request for change)?

Independent of that, I'd get why linking might be problematic, but this simply adds cdrtools to $PATH, it doesn't link, neither static nor dynamically.
