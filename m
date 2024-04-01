From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kid3: build with qt6 and KDE support
Date: Mon, 01 Apr 2024 18:15:12 +0000
Message-ID: <300720.rc1546667749@nixpkgs.nixlore.dev>
In-Reply-To: <300720.patch.25e819d334c7@nixpkgs.nixlore.dev>
References: <300720@nixpkgs.nixlore.dev> <300720.patch.25e819d334c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300720#discussion_r1546667749
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/kid3/default.nix b/pkgs/applications/audio/kid3/default.nix
> @@ -53,27 +61,34 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    kio
> +    kxmlgui
> +    phonon
> +  ]);
>  
> -  cmakeFlags = [ "-DWITH_APPS=Qt;CLI" ];
> -  NIX_LDFLAGS = "-lm -lpthread";
> +  cmakeFlags = [ "-DWITH_APPS=${lib.concatStringsSep ";" apps}" ];

```suggestion
  cmakeFlags = [ lib.cmakeFeature "WITH_APPS" (lib.concatStringsSep ";" apps) ];
```
