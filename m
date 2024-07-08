From: "Lucus16" <Lucus16@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghdl-gcc: init at 4.1.0
Date: Mon, 08 Jul 2024 15:46:06 +0000
Message-ID: <322259.rc1668884580@nixpkgs.nixlore.dev>
In-Reply-To: <322259.patch.8dbbabec08ce@nixpkgs.nixlore.dev>
References: <322259@nixpkgs.nixlore.dev> <322259.patch.8dbbabec08ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322259#discussion_r1668884580
X-GitHub-Login: Lucus16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/ghdl/package.nix b/pkgs/by-name/gh/ghdl/package.nix
> @@ -47,14 +61,44 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +
> +  buildPhase = lib.optionalString (backend == "gcc") ''
> +    make copy-sources
> +    mkdir gcc-objs
> +    cd gcc-objs
> +    ../gcc-${gcc-unwrapped.version}/configure \
> +      --with-native-system-header-dir=/include \
> +      --with-build-sysroot=${lib.getDev stdenv.cc.libc} \

It's probably better to accept `glibc` as an argument so users can override it if they want to.
```suggestion
      --with-build-sysroot=${lib.getDev glibc} \
```
