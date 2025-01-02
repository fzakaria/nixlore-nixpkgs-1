From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] peazip: 10.1.0 -> 10.2.0
Date: Thu, 02 Jan 2025 07:21:06 +0000
Message-ID: <370083.rc1900597187@nixpkgs.nixlore.dev>
In-Reply-To: <370083.patch.ea75ad05741a@nixpkgs.nixlore.dev>
References: <370083@nixpkgs.nixlore.dev> <370083.patch.ea75ad05741a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370083#discussion_r1900597187
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pe/peazip/package.nix b/pkgs/by-name/pe/peazip/package.nix
> @@ -33,14 +34,15 @@ stdenv.mkDerivation rec {
> [...]
>      lazarus
>      fpc
>    ];
>  
>    buildInputs = [
>      xorg.libX11
> -    libsForQt5.libqtpas
> +    qt6.qtbase

Could be in a:

```nix
] ++ (with qt6Packages; [
```

…together with the `libqtpas` to save the repeated `qt6Packages`, but:

```suggestion
    qt6Packages.qtbase
```

…is fine.
