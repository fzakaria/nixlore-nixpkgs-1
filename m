From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cups-brother-dcpt310: init at 1.0.1
Date: Thu, 20 Jun 2024 20:43:25 +0000
Message-ID: <309096.rc1648108699@nixpkgs.nixlore.dev>
In-Reply-To: <309096.rc1647509217@nixpkgs.nixlore.dev>
References: <309096@nixpkgs.nixlore.dev> <309096.rc1647509217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309096#discussion_r1648108699
X-GitHub-Login: Pandapip1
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

Oh, so the binary itself is 32-bit. That makes sense. Consider this resolved.
