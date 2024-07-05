From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] melonDS: darwin support
Date: Fri, 05 Jul 2024 21:07:45 +0000
Message-ID: <324673.rc1667155084@nixpkgs.nixlore.dev>
In-Reply-To: <324673.rc1666170628@nixpkgs.nixlore.dev>
References: <324673@nixpkgs.nixlore.dev> <324673.rc1666170628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324673#discussion_r1667155084
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/melonDS/package.nix b/pkgs/by-name/me/melonDS/package.nix
> @@ -46,16 +48,26 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  ] ++ lib.optionals stdenv.isDarwin [
> +    "--prefix DYLD_LIBRARY_PATH : ${lib.makeLibraryPath [ libpcap ]}"
>    ];
>  
> +  installPhase = lib.optionalString stdenv.isDarwin ''
> +    runHook preInstall
> +    mkdir -p $out/Applications
> +    cp -r melonDS.app $out/Applications/

> yes; it should be faster and not cause duplication of what's basically all of $out.

Why? There are no guarantees that the files are in the same filesystem, as far as I remember.

Also, moving things around - copy-then-delete - is not how the typical installation scripts do the things. 
They usually employ the `install` command - that has [some differences from `cp`](https://unix.stackexchange.com/questions/104982/why-use-install-rather-than-cp-and-mkdir) - instead of `mv`.

And, taking out space in a disposable intermediate-build directory?
This is not an issue - or else each and every package manager should run `make distclean`  or `rm -fr $builderDirectory` as its last phase...

Finally, as far as I remember, Nix allows to keep the build directory, for debugging purposes. 
Copying (instead of moving) can be useful in this scenario.
