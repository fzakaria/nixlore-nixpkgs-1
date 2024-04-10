From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] blastem: init at 0.6.2-unstable-2024-03-31
Date: Wed, 10 Apr 2024 11:43:05 +0000
Message-ID: <301312.rc1559293116@nixpkgs.nixlore.dev>
In-Reply-To: <301312.patch.36da6659911b@nixpkgs.nixlore.dev>
References: <301312@nixpkgs.nixlore.dev> <301312.patch.36da6659911b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301312#discussion_r1559293116
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/blastem/package.nix b/pkgs/by-name/bl/blastem/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +  # Luckily, menu.bin doesn't need to be present for the emulator to function
> +
> +  makeFlags = [ "HOST_ZLIB=1" ];
> +
> +  env.NIX_CFLAGS_COMPILE = "-I${lib.getDev SDL2}/include/SDL2";
> +
> +  installPhase = ''
> +    runHook preBuild

```suggestion
    runHook preInstall
```

Also `postInstall`
