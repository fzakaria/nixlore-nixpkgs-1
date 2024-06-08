From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/39] Get julia working on aarch64-darwin
Date: Sat, 08 Jun 2024 19:20:54 +0000
Message-ID: <317900.rc1632094347@nixpkgs.nixlore.dev>
In-Reply-To: <317900.patch.cb69395a4120@nixpkgs.nixlore.dev>
References: <317900@nixpkgs.nixlore.dev> <317900.patch.cb69395a4120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317900#discussion_r1632094347
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/julia/generic.nix b/pkgs/development/compilers/julia/generic.nix
> @@ -50,27 +59,39 @@ stdenv.mkDerivation rec {
> [...]
>    # remove forbidden reference to $TMPDIR
>    preFixup = ''
> +  '' + lib.optionalString stdenv.hostPlatform.isElf (''
>      for file in libcurl.so libgmpxx.so libmpfr.so; do
>        patchelf --shrink-rpath --allowed-rpath-prefixes ${builtins.storeDir} "$out/lib/julia/$file"
>      done
> -  '';
> +  '');

```suggestion
  '';
```

The parentheses are extraneous.
