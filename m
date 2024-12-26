From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imager: init at 4.4-01
Date: Thu, 26 Dec 2024 19:20:57 +0000
Message-ID: <367248.rc1898073574@nixpkgs.nixlore.dev>
In-Reply-To: <367248.patch.f651ab9b7b13@nixpkgs.nixlore.dev>
References: <367248@nixpkgs.nixlore.dev> <367248.patch.f651ab9b7b13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367248#discussion_r1898073574
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/imager/package.nix b/pkgs/by-name/im/imager/package.nix
> @@ -0,0 +1,112 @@
> [...]
> +    ]);
> +
> +  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isClang "-Wno-unused-command-line-argument";
> +
> +  # Workaround for https://github.com/NixOS/nixpkgs/issues/304528
> +  env.GAG_CPP = lib.optionalString stdenv.hostPlatform.isDarwin "${gfortran.outPath}/bin/cpp";
> +
> +  NIX_LDFLAGS = lib.optionalString stdenv.isDarwin (

```suggestion
  NIX_LDFLAGS = lib.optionalString stdenv.hostPlatform.isDarwin (
```
