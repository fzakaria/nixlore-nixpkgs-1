From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wipe: fix build
Date: Sun, 29 Dec 2024 01:26:08 +0000
Message-ID: <368686.rc1899045836@nixpkgs.nixlore.dev>
In-Reply-To: <368686.patch.1c0c13464d39@nixpkgs.nixlore.dev>
References: <368686@nixpkgs.nixlore.dev> <368686.patch.1c0c13464d39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368686#discussion_r1899045836
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/wipe/package.nix b/pkgs/by-name/wi/wipe/package.nix
> @@ -13,6 +14,11 @@ stdenv.mkDerivation rec {
>      sha256 = "180snqvh6k6il6prb19fncflf2jcvkihlb4w84sbndcv1wvicfa6";
>    };
>  
> +  nativeBuildInputs = [ autoreconfHook ];
> +
> +  # ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
> +  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isClang "-Wno-error=implicit-function-declaration";

```suggestion
  # fdatasync is undocumented on darwin with no header file which
  # breaks the build. use fsync instead
  configureFlags =
    lib.optional stdenv.hostPlatform.isDarwin "ac_cv_func_fdatasync=no";
```
