From: "cezdro" <cezdro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] android-translation-layer: init at 0-unstable-2025-07-14
Date: Tue, 04 Feb 2025 11:51:43 +0000
Message-ID: <357220.c2633678384@nixpkgs.nixlore.dev>
In-Reply-To: <357220@nixpkgs.nixlore.dev>
References: <357220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357220#issuecomment-2633678384
X-GitHub-Login: cezdro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am getting this error when building art-standalone:
```
/nix/store/a1cr17kwgakznfw4pp8paw8yv189ikk5-binutils-2.43.1/bin/ld: cannot find -ldl_bio: No such file or directory
collect2: error: ld returned 1 exit status
```
The only change I made was converting files to overlays, so they would work with Snowfall:

overlays/art-standalone/default.nix
```nix
{lib, ...}: final: prev: {
  art-standalone = prev.stdenv.mkDerivation (finalAttrs: {
    pname = "art-standalone";
    version = "0-unstable-2025-01-15";

    src = prev.fetchFromGitLab {
      owner = "android_translation_layer";
      repo = "art_standalone";
      rev = "aa709f68d03e83d35c5e8a58e77760e5be9185bc";
      hash = "sha256-YNAXbtcaZHWaFPbJ+wUFfuHAwU3HrwF6tx6lQzlkWZA=";
    };

    patches = [./add-liblog-dep.patch];

    enableParallelBuilding = true;

    strictDeps = true;

    nativeBuildInputs = with prev; [
      jdk17
      python3
      which
      zip
    ];

    buildInputs = with final; [
      bionic-translation
      expat
      icu
      libbsd
      libcap
      lz4
      openssl
      wolfssl
      xz
      zlib
    ];

    postPatch = ''
      chmod +x dalvik/dx/etc/{dx,dexmerger}
      patchShebangs .
      sed -i "s|/bin/bash|${prev.runtimeShell}|" build/core/config.mk build/core/main.mk
    '';

    makeFlags = [
      "____LIBDIR=lib"
      "____PREFIX=${placeholder "out"}"
      "____INSTALL_ETC=${placeholder "out"}/etc"
    ];

    meta = {
      description = "Art and dependencies with modifications to make it work on Linux";
      homepage = "https://gitlab.com/android_translation_layer/art_standalone";
      # No license specified yet
      license = lib.licenses.unfree;
      platforms = lib.platforms.all;
      maintainers = with lib.maintainers; [onny];
    };
  });
}
```
overlays/bionic-translation/default.nix
```nix
{lib, ...}: final: prev: {
  bionic-translation = prev.stdenv.mkDerivation (finalAttrs: {
    pname = "bionic-translation";
    version = "0-unstable-2025-01-19";

    src = prev.fetchFromGitLab {
      owner = "android_translation_layer";
      repo = "bionic_translation";
      rev = "38cbae66d5c82a26e6b81c4c17733f17fada4f85";
      hash = "sha256-CHBf77YAXiOoNwZxCCSCkHOBKwQXrWrWmZyHmhsYAVI=";
    };

    nativeBuildInputs = with prev; [
      meson
      ninja
      pkg-config
      cmake
    ];

    buildInputs = with prev; [
      mesa
      wayland.dev
      libglvnd
      libbsd
      libunwind
      libelf
    ];

    enableParallelBuilding = true;

    configurePhase = ''
      meson setup builddir
    '';

    buildPhase = ''
      cd builddir; meson compile
    '';

    installPhase = ''
      DESTDIR=$out meson install
    '';

    postInstall = ''
      mv $out/usr/local/lib $out/lib
      mv $out/usr/local/share $out/share
      rm -r $out/usr
    '';

    meta = {
      description = "Set of libraries for loading bionic-linked .so files on musl/glibc";
      homepage = "https://gitlab.com/android_translation_layer/bionic_translation";
      # No license specified yet
      license = lib.licenses.unfree;
      platforms = lib.platforms.all;
      maintainers = with lib.maintainers; [onny];
    };
  });
}
```
**EDIT:** Removing `enableParallelBuilding`, `configurePhase`, `buildPhase`, `installPhase` and `postInstall` from `art-standalone` specification worked. I don't know why, but the library wasn't moved to `$out/lib`. Nix can handle Meson automatically, so there is no need for writing these phases. I also didn't find any reference to CMake in the repository, so I removed `cmake` from `buildInputs`.
