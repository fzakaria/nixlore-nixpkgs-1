From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] wfview: init at latest
Date: Wed, 29 Nov 2023 23:29:25 +0000
Message-ID: <269686.rc1409987528@nixpkgs.nixlore.dev>
In-Reply-To: <269686.patch.4aa075d68c9a@nixpkgs.nixlore.dev>
References: <269686@nixpkgs.nixlore.dev> <269686.patch.4aa075d68c9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269686#discussion_r1409987528
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/qcustomplot/default.nix b/pkgs/applications/graphics/qcustomplot/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  pname = "qcustomplot";
> +  version = "2.1.1";
> +  src = fetchurl {
> +    url = "https://www.qcustomplot.com/release/${version}/QCustomPlot-source.tar.gz";
> +    sha256 = "sha256:Xi0i3sd5248B81fL2yXlT7z5ca2u516ujXrSRESHGC8=";
> +  };
> +  patches = [ ./add-cmake.patch ];
> +  cmakeFlags = [ "-DUSE_QT_VERSION=5" ];

I have found that Archlinux does not use cmake, but qmake.

https://gitlab.archlinux.org/archlinux/packaging/packages/qcustomplot/-/blob/main/PKGBUILD?ref_type=heads

Remove the cmake patches - let's respect upstream.
