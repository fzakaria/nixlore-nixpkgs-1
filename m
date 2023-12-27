From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sc-im: make libxls optional
Date: Wed, 27 Dec 2023 15:55:06 +0000
Message-ID: <272449.rc1437122902@nixpkgs.nixlore.dev>
In-Reply-To: <272449.patch.b0a6ea2442cc@nixpkgs.nixlore.dev>
References: <272449@nixpkgs.nixlore.dev> <272449.patch.b0a6ea2442cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272449#discussion_r1437122902
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/sc-im/default.nix b/pkgs/applications/misc/sc-im/default.nix
> @@ -35,12 +36,10 @@ stdenv.mkDerivation rec {
> [...]
>      gnuplot
> -    libxls
> -    libxlsxwriter
>      libxml2
>      libzip
>      ncurses
> -  ];
> +  ] ++ (if xlsSupport then [ libxls libxlsxwriter ] else [ ]);

```suggestion
  ] ++ lib.optionals xlsSupport [
    libxls
    libxlsxwriter
  ];
```
