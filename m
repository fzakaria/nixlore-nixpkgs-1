From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cosmic-bg: add FHS substitutes and upstream patch
Date: Sun, 13 Apr 2025 09:44:21 +0000
Message-ID: <398312.rc2041086961@nixpkgs.nixlore.dev>
In-Reply-To: <398312.patch.4a116543a3de@nixpkgs.nixlore.dev>
References: <398312@nixpkgs.nixlore.dev> <398312.patch.4a116543a3de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398312#discussion_r2041086961
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-bg/package.nix b/pkgs/by-name/co/cosmic-bg/package.nix
> @@ -21,6 +22,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
>    };
>  
> +  patches = [
> +  ];
> +
> +  postPatch = ''
> +    substituteInPlace config/src/lib.rs data/v1/all \
> +      --replace-fail '/usr/share/backgrounds/cosmic/orion_nebula_nasa_heic0601a.jpg' "${cosmic-wallpapers}/share/backgrounds/cosmic/orion_nebula_nasa_heic0601a.jpg"

[nit] I would write this as follows, so that the line doesn't end up so long:

```sh
    substituteInPlace config/src/lib.rs data/v1/all --replace-fail \
      '/usr/share/backgrounds/cosmic/orion_nebula_nasa_heic0601a.jpg' \
      "${cosmic-wallpapers}/share/backgrounds/cosmic/orion_nebula_nasa_heic0601a.jpg"
```
