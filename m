From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] krita: 5.1.5 -> 5.2.0
Date: Fri, 27 Oct 2023 15:14:55 +0000
Message-ID: <261138.rc1374721671@nixpkgs.nixlore.dev>
In-Reply-To: <261138.patch.7a40fdc288e6@nixpkgs.nixlore.dev>
References: <261138@nixpkgs.nixlore.dev> <261138.patch.7a40fdc288e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261138#discussion_r1374721671
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ks/kseexpr/package.nix b/pkgs/by-name/ks/kseexpr/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +    # see https://github.com/NixOS/nixpkgs/issues/144170
> +    ./cmake_libdir.patch
> +  ];
> +  buildInputs = [
> +    qt5.qtbase
> +    bison flex llvm libsForQt5.ki18n
> +  ];
> +  nativeBuildInputs = [ cmake qt5.wrapQtAppsHook extra-cmake-modules ];

```suggestion
  nativeBuildInputs = [
    cmake
    extra-cmake-modules
    qt5.wrapQtAppsHook
  ];
  buildInputs = [
    bison
    flex
    libsForQt5.ki18n
    llvm
    qt5.qtbase
  ];

```
