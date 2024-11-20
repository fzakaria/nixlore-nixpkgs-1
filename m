From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] littlegptracker: 0-unstable-2020-11-26 -> 1.4.2
Date: Wed, 20 Nov 2024 21:43:49 +0000
Message-ID: <352617.rc1851020312@nixpkgs.nixlore.dev>
In-Reply-To: <352617.patch.f043602b93f8@nixpkgs.nixlore.dev>
References: <352617@nixpkgs.nixlore.dev> <352617.patch.f043602b93f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352617#discussion_r1851020312
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/littlegptracker/default.nix b/pkgs/applications/audio/littlegptracker/default.nix
> @@ -1,75 +1,63 @@
> [...]
> -  makeFlags = [ "CXX=${stdenv.cc.targetPrefix}c++" ]
> -    ++ lib.optionals stdenv.hostPlatform.isLinux  [ "PLATFORM=DEB" ]
> -    ++ lib.optionals stdenv.hostPlatform.isDarwin [ "PLATFORM=OSX" ];
> +  makeFlags = [ "CXX=${stdenv.cc.targetPrefix}c++" "PLATFORM=${platform}" ];
>  
> -  env.NIX_CFLAGS_COMPILE = toString ([ "-fpermissive" ] ++
> -    lib.optional stdenv.hostPlatform.isAarch64 "-Wno-error=narrowing");
> +  NIX_LDFLAGS = lib.optional stdenv.isDarwin "-framework Foundation";

```suggestion
  env.NIX_LDFLAGS = lib.optionalString stdenv.hostPlatform.isDarwin "-framework Foundation";
```
