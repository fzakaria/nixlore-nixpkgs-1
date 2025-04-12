From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yosys: mark as broken on darwin
Date: Sat, 12 Apr 2025 11:24:03 +0000
Message-ID: <398107.rc2040636542@nixpkgs.nixlore.dev>
In-Reply-To: <398107.rc2040627702@nixpkgs.nixlore.dev>
References: <398107@nixpkgs.nixlore.dev> <398107.rc2040627702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398107#discussion_r2040636542
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/yosys/default.nix b/pkgs/development/compilers/yosys/default.nix
> @@ -177,6 +177,23 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      #
> +      # make -C tests/sim -f run-test.mk
> +      # make[1]: Entering directory '/private/tmp/nix-build-yosys-0.51.drv-1/source/tests/sim'
> +      # dyld[64511]: Library not loaded: @rpath/libJudy.1.dylib
> +      #   Referenced from: <9DDACBAD-0218-3996-8431-48572F6EABDF> /nix/store/pglbyz3zdwigkcmjpdc15ff7d577372l-gtkwave-3.3.121/bin/.vcd2fst-wrapped
> +      #   Reason: tried: '/usr/local/lib/libJudy.1.dylib' (no such file), '/usr/lib/libJudy.1.dylib' (no such file, not in dyld cache)
> +      # ERROR: Shell command failed!
> +      lib.systems.inspect.patterns.isDarwin

`platforms.darwin` is a list. Also, I am pretty sure that it is common to use `lib.systems.inspect.patterns.isDarwin` in `meta.badPlatforms`.
