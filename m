From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] littlegptracker: 0-unstable-2020-11-26 -> 1.4.2
Date: Wed, 20 Nov 2024 21:47:45 +0000
Message-ID: <352617.rc1851024031@nixpkgs.nixlore.dev>
In-Reply-To: <352617.patch.f043602b93f8@nixpkgs.nixlore.dev>
References: <352617@nixpkgs.nixlore.dev> <352617.patch.f043602b93f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352617#discussion_r1851024031
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/littlegptracker/default.nix b/pkgs/applications/audio/littlegptracker/default.nix
> @@ -1,75 +1,63 @@
> [...]
> -    lib.optional stdenv.hostPlatform.isAarch64 "-Wno-error=narrowing");
> +  NIX_LDFLAGS = lib.optional stdenv.isDarwin "-framework Foundation";
>  
> -  NIX_LDFLAGS = lib.optional stdenv.hostPlatform.isDarwin "-framework Foundation";
> +  installPhase = let extension = if stdenv.isDarwin then "app" else "x64";
> +    in ''
> +    runHook preInstall
> +    install -Dsm555 lgpt.${extension} $out/lib/lgpt/lgpt

Doesn't fixupPhase strip everything anyway (conditionally on dontStrip)?

```suggestion
    install -Dm555 lgpt.${extension} $out/lib/lgpt/lgpt
```
