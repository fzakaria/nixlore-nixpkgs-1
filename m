From: "outfoxxed" <outfoxxed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quickshell: init at 0.1.0
Date: Fri, 13 Jun 2025 05:22:49 +0000
Message-ID: <416311.rc2144228031@nixpkgs.nixlore.dev>
In-Reply-To: <416311.rc2144152668@nixpkgs.nixlore.dev>
References: <416311@nixpkgs.nixlore.dev> <416311.rc2144152668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416311#discussion_r2144228031
X-GitHub-Login: outfoxxed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qu/quickshell/package.nix b/pkgs/by-name/qu/quickshell/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +    qt6.qtbase
> +    qt6.qtdeclarative
> +    qt6.qtsvg
> +    qt6.qtwayland
> +    wayland
> +    libdrm
> +    libgbm
> +    breakpad

Enabling strictDeps with Qt packages in buildInputs results in CMake failing:
```
-- Could NOT find Qt6Qml (missing: Qt6Qml_DIR)
CMake Error at CMakeLists.txt:127 (find_package):
  Found package configuration file:

    /nix/store/8qs879yx84gng0yljdybwi4fbbgg3dyy-qtbase-6.9.0/lib/cmake/Qt6/Qt6Config.cmake

  but it set Qt6_FOUND to FALSE so package "Qt6" is considered to be NOT
  FOUND.  Reason given by package:

  Failed to find required Qt component "Qml".

  Expected Config file at
  "/nix/store/8qs879yx84gng0yljdybwi4fbbgg3dyy-qtbase-6.9.0/lib/cmake/Qt6Qml/Qt6QmlConfig.cmake"
  does NOT exist



  Configuring with --debug-find-pkg=Qt6Qml might reveal details why the
  package was not found.

  Configuring with -DQT_DEBUG_FIND_PACKAGE=ON will print the values of some
  of the path variables that find_package uses to try and find the package.
```

As such I've disabled strictDeps, but left non Qt dependencies where strictDeps required them to build:
- build-only tools are in nativeBuildInputs
- runtime dependencies are in buildInputs
- static libraries are in buildInputs
- header only libraries are in buildInputs

As far as I can tell this is correct.
