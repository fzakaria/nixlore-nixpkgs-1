From: "luna-1024" <luna-1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cups-brother-dcpt310: init at 1.0.1
Date: Thu, 20 Jun 2024 20:22:57 +0000
Message-ID: <309096.rc1648087099@nixpkgs.nixlore.dev>
In-Reply-To: <309096.rc1647509217@nixpkgs.nixlore.dev>
References: <309096@nixpkgs.nixlore.dev> <309096.rc1647509217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309096#discussion_r1648087099
X-GitHub-Login: luna-1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cups-brother-dcpt310/package.nix b/pkgs/by-name/cu/cups-brother-dcpt310/package.nix
> @@ -0,0 +1,118 @@
> [...]
> +    substituteInPlace $out/opt/brother/Printers/dcpt310/cupswrapper/brother_lpdwrapper_dcpt310 \
> +      --replace "PRINTER =~" "PRINTER = \"dcpt310\"; #" \
> +      --replace "my \$basedir = \`readlink \$0\`" "my \$basedir = \"$out/opt/brother/Printers/dcpt310/\"" \
> +      --replace "my \$lpdconf = \$LPDCONFIGEXE.\$PRINTER;" "my \$lpdconf = \"$out/bin/brprintconf_dcpt310\";"
> +
> +
> +    patchelf --set-interpreter "$interpreter" "$out/opt/brother/Printers/dcpt310/lpd/brdcpt310filter" \
> +      --set-rpath ${ lib.makeLibraryPath [ pkgsi686Linux.stdenv.cc.cc ] }

This is for setting the library path of a 32-bit executable (distributed from Brother already as a binary). A 32-bit executable cannot use 64-bit libraries.

The rpath is set becauce the program needs `libstdc++.so.6` and `libgcc_s.so.1` findable within the library path. Maybe it is strange to use stdenv.cc.cc instead of directly using a gcc related package for this provided binary, but it is [common historically in nixpkgs](https://github.com/search?q=repo%3ANixOS%2Fnixpkgs%20makelibrarypath%20stdenv.cc.cc&type=code) for whatever reason. We could change `pkgsi686Linux.stdenv.cc.cc` to `pkgsi686Linux.gcc.cc` which looks to be more correct if this package is in scope of a user [override of stdenv's gcc to clang](https://nixos.wiki/wiki/Using_Clang_instead_of_GCC).
