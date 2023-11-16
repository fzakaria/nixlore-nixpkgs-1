From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firebird-emu: support darwin
Date: Thu, 16 Nov 2023 23:24:03 +0000
Message-ID: <267909.rc1396492490@nixpkgs.nixlore.dev>
In-Reply-To: <267909.patch.0de1f14ac047@nixpkgs.nixlore.dev>
References: <267909@nixpkgs.nixlore.dev> <267909.patch.0de1f14ac047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267909#discussion_r1396492490
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/firebird-emu/default.nix b/pkgs/applications/emulators/firebird-emu/default.nix
> @@ -12,16 +19,24 @@ mkDerivation rec {
>      hash = "sha256-ZptjlnOiF+hKuKYvBFJL95H5YQuR99d4biOco/MVEmE=";
>    };
>  
> -  nativeBuildInputs = [ qmake ];
> +  NIX_CFLAGS_COMPILE = lib.optionals (stdenv.cc.isClang && stdenv.isDarwin) [
> +    "-fno-lto" # work around https://github.com/NixOS/nixpkgs/issues/19098
> +  ];

```suggestion
  # work around https://github.com/NixOS/nixpkgs/issues/19098
  env.NIX_CFLAGS_COMPILE = lib.optionalString (stdenv.cc.isClang && stdenv.isDarwin) "-fno-lto";
```
