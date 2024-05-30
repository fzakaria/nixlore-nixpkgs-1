From: "mjoerg" <mjoerg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ccache: 4.9.1 -> 4.10
Date: Thu, 30 May 2024 12:04:23 +0000
Message-ID: <315714.rc1620580824@nixpkgs.nixlore.dev>
In-Reply-To: <315714.patch.d148e5a6dad2@nixpkgs.nixlore.dev>
References: <315714@nixpkgs.nixlore.dev> <315714.patch.d148e5a6dad2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315714#discussion_r1620580824
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cc/ccache/package.nix b/pkgs/by-name/cc/ccache/package.nix
> @@ -39,7 +46,14 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    doctest
> +    fmt
> +    perl
> +    xxHash
> +  ];
>    buildInputs = [ zstd ];
>  
>    cmakeFlags = [

The new dependencies should go into `buildInputs`.  We can also add `hiredis`, and remove the `REDIS_STORAGE_BACKEND` flag.
```suggestion
  nativeBuildInputs = [
    asciidoctor
    cmake
    perl
  ];
  buildInputs = [
    doctest
    fmt
    hiredis
    xxHash
    zstd
  ];
```
