From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5.qtsvg: Fix cross
Date: Sun, 26 May 2024 15:18:12 +0000
Message-ID: <314724.rc1615223203@nixpkgs.nixlore.dev>
In-Reply-To: <314724.rc1615028436@nixpkgs.nixlore.dev>
References: <314724@nixpkgs.nixlore.dev> <314724.rc1615028436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314724#discussion_r1615223203
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/qtModule.nix b/pkgs/development/libraries/qt-5/qtModule.nix
> @@ -25,8 +25,14 @@ mkDerivation (args // {
> [...]
> -      perl qmake
> +      perl
> +      # `qmake`(`pkgsBuildHost.qt5.qmake`) propagates `qtbase` which causes there to be
> +      # `pkgsBuildHost.qt5.qtbase` and the `pkgsHostTarget.qt5.qtbase.dev` in the build environment
> +      (if (stdenv.buildPlatform != stdenv.hostPlatform) then pkgsHostTarget.qt5.qmake else qmake)
>      ] ++ lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [
> +      # .dev is required for binaries
> +      # qmake propagates `qtbase` but on cross it's in `depsTargetTargetPropagated` so it's treated as a `buildInput`

Because
```
$ nix build ".#pkgsCross.aarch64-multiplatform.qt5.qtbase^*"
$ file ./result-dev/bin/moc
./result-dev/bin/moc: ELF 64-bit LSB executable, x86-64, version 1 (GNU/Linux), dynamically linked, interpreter /nix/store/k7zgvzp2r31zkg9xqgjim7mbknryv6bs-glibc-2.39-52/lib/ld-linux-x86-64.so.2, for GNU/Linux 3.10.0, not stripped
```

https://github.com/NixOS/nixpkgs/pull/267311 looks like a cleaner option
