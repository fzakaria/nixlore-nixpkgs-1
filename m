From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {kmscon,libtsm}: bump revision to latest
Date: Thu, 20 Feb 2025 13:20:37 +0000
Message-ID: <383631.rc1963554376@nixpkgs.nixlore.dev>
In-Reply-To: <383631.patch.71aecd746796@nixpkgs.nixlore.dev>
References: <383631@nixpkgs.nixlore.dev> <383631.patch.71aecd746796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383631#discussion_r1963554376
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/km/kmscon/package.nix b/pkgs/by-name/km/kmscon/package.nix
> @@ -57,34 +61,14 @@ stdenv.mkDerivation rec {
> [...]
> -  ];
> +  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isGNU "-O " + flags;
>  
>    enableParallelBuilding = true;
>  
> +  patches = [
> +    ./sandbox.patch
> +  ]; # Meson attempts to fiddle with /etc/systemd/system. TERRIBLE.

```suggestion
    # Meson attempts to fiddle with /etc/systemd/system
    ./sandbox.patch
  ];
```
