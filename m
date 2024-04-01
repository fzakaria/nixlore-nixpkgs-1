From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qlcplus: 4.12.3 -> 4.13.0
Date: Mon, 01 Apr 2024 14:42:06 +0000
Message-ID: <297272.rc1546401329@nixpkgs.nixlore.dev>
In-Reply-To: <297272.patch.14287d65a267@nixpkgs.nixlore.dev>
References: <297272@nixpkgs.nixlore.dev> <297272.patch.14287d65a267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297272#discussion_r1546401329
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/qlcplus/default.nix b/pkgs/applications/misc/qlcplus/default.nix
> @@ -1,30 +1,22 @@
> [...]
> -      sha256 = "1zhrg6ava1nyc97xcx75r02zzkxmar0973w4jwkm5ch3iqa8bqnh";
> -    })
> -  ];
> -
>    nativeBuildInputs = [ qmake pkg-config ];
>    buildInputs = [
> -    udev qtmultimedia qtscript alsa-lib ola libftdi1 libusb-compat-0_1 libsndfile libmad
> +    udev qtmultimedia qtscript qt5.qtserialport alsa-lib ola libftdi1 libusb-compat-0_1 libsndfile libmad

```suggestion
    udev qtmultimedia qtscript qtserialport alsa-lib ola libftdi1 libusb-compat-0_1 libsndfile libmad
```

Should work, since this package is called by `libsForQt5.callPackage` (See in `pkgs/top-level/all-packages.nix`). In this way, packages under `libsForQt5` are made available as inputs (Just like toplevel packages in `callPackage`).
