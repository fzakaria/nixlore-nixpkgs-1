From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libbsd: fix version script with lld 17+
Date: Sun, 16 Jun 2024 04:09:15 +0000
Message-ID: <319976.rc1641605868@nixpkgs.nixlore.dev>
In-Reply-To: <319976.rc1641598643@nixpkgs.nixlore.dev>
References: <319976@nixpkgs.nixlore.dev> <319976.rc1641598643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319976#discussion_r1641605868
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libbsd/default.nix b/pkgs/development/libraries/libbsd/default.nix
> @@ -35,6 +35,9 @@ stdenv.mkDerivation rec {
>      url = "https://gitlab.freedesktop.org/libbsd/libbsd.git";
>    };
>  
> +   # Fix undefined reference errors with version script under LLVM.
> +  NIX_LDFLAGS = lib.optionalString (stdenv.cc.bintools.isLLVM && lib.versionAtLeast stdenv.cc.bintools.version "17") "--undefined-version";

well, env vars should be under the `env` attribute anyway which makes this easy.

```nix
env = lib.optionalAttrs (stdenv.cc.bintools.isLLVM && lib.versionAtLeast stdenv.cc.bintools.version "17") {
  NIX_LDFLAGS = "--undefined-version";
};
```
but that generates an infinite recursion accessing `stdenv.cc.bintools` IIRC as we tried to do this before in other packages but ended up just using either `makeFlags` or `configureFlags` which were already used in the derivation to avoid rebuilds. however, none of those tricks will work for this one if the infinite recursion is real.
