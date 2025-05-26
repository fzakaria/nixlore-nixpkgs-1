From: "gshpychka" <gshpychka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] miniaudio: export miniaudio header
Date: Mon, 26 May 2025 15:58:43 +0000
Message-ID: <411069.rc2107601884@nixpkgs.nixlore.dev>
In-Reply-To: <411069.patch.640036c10ee7@nixpkgs.nixlore.dev>
References: <411069@nixpkgs.nixlore.dev> <411069.patch.640036c10ee7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411069#discussion_r2107601884
X-GitHub-Login: gshpychka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/miniaudio/package.nix b/pkgs/by-name/mi/miniaudio/package.nix
> @@ -16,7 +16,9 @@ stdenv.mkDerivation rec {
>  
>    installPhase = ''
>      mkdir -p $out
> +    mkdir -p $out/include
>      cp -r $src/* $out/
> +    cp -r $src/miniaudio.h $out/include/

It's not a directory, so `-r` is not needed.

I'm curious, though - do we need `miniaudio.h` both in `$src` and in `$src/include`?

```suggestion
    cp $src/miniaudio.h $out/include/
```
