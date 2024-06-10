From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] mesa: default to Apple libGL on Darwin
Date: Mon, 10 Jun 2024 02:58:09 +0000
Message-ID: <290421.rc1632515101@nixpkgs.nixlore.dev>
In-Reply-To: <290421.patch.eb5462aed2f6@nixpkgs.nixlore.dev>
References: <290421@nixpkgs.nixlore.dev> <290421.patch.eb5462aed2f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290421#discussion_r1632515101
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mesa/stubs.nix b/pkgs/development/libraries/mesa/stubs.nix
> @@ -1,50 +1,37 @@
> [...]
>    buildCommand = if stdenv.hostPlatform.isDarwin then ''
> -    mkdir -p $out/nix-support $dev
> -    echo ${OpenGL} >> $out/nix-support/propagated-build-inputs
> -    ln -s ${mesa.out}/lib $out/lib
> +    mkdir -p $out/nix-support $dev/lib/pkgconfig $dev/nix-support
>  
> -    mkdir -p $dev/lib/pkgconfig $dev/nix-support
> +    echo ${OpenGL} >> $out/nix-support/propagated-build-inputs

This won’t work with `overrideSDK`. The OpenGL framework needs to be added to `propagatedBuildInputs`, so `overrideSDK` can know about the framework dependency being propagated.
