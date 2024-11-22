From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghostscript: fix install names on Darwin
Date: Fri, 22 Nov 2024 07:54:40 +0000
Message-ID: <358079.rc1853428095@nixpkgs.nixlore.dev>
In-Reply-To: <358079@nixpkgs.nixlore.dev>
References: <358079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358079#discussion_r1853428095
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/ghostscript/package.nix b/pkgs/by-name/gh/ghostscript/package.nix
> @@ -96,6 +96,8 @@ stdenv.mkDerivation rec {
>    ;
>  
>    preConfigure = ''
> +    export DARWIN_LDFLAGS_SO_PREFIX=$out/lib/

Assuming that the variable is needed for `autoconf` (otherwise it's more common to append at the end).

```suggestion
  preConfigure = ''
    ${lib.optionalString stdenv.hostPlatform.isDarwin ''
      export DARWIN_LDFLAGS_SO_PREFIX=$out/lib/
    ''}
```

or prepend it:

```
preConfigure= lib.optionalString stdenv.hostPlatform.isDarwin ''
      export DARWIN_LDFLAGS_SO_PREFIX=$out/lib/
    '' + ''
    [the rest]
```
