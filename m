From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] melonDS: darwin support
Date: Fri, 05 Jul 2024 02:34:39 +0000
Message-ID: <324673.rc1666170628@nixpkgs.nixlore.dev>
In-Reply-To: <324673.patch.0da1ef93cb1c@nixpkgs.nixlore.dev>
References: <324673@nixpkgs.nixlore.dev> <324673.patch.0da1ef93cb1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324673#discussion_r1666170628
X-GitHub-Login: getchoo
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

```suggestion
    mv melonDS.app $out/Applications/
```
this will help save a bit of space when building
