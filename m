From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] SDL_ttf: fix build on darwin
Date: Sun, 06 Apr 2025 22:33:49 +0000
Message-ID: <396668.rc2030290325@nixpkgs.nixlore.dev>
In-Reply-To: <396668.patch.c2de1554f05b@nixpkgs.nixlore.dev>
References: <396668@nixpkgs.nixlore.dev> <396668.patch.c2de1554f05b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396668#discussion_r2030290325
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sd/SDL_ttf/package.nix b/pkgs/by-name/sd/SDL_ttf/package.nix
> @@ -33,6 +33,8 @@ stdenv.mkDerivation (finalAttrs: {
>      (lib.enableFeature enableSdltest "sdltest")
>    ];
>  
> +  NIX_LDFLAGS = "-liconv";

```suggestion
  env.NIX_LDFLAGS = "-liconv";
```

or `env.NIX_LDFLAGS = lib.optionalString stdenv.hostPlatform.isDarwin "-liconv";`
