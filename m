From: "ners" <ners@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] console-setup: init at 1.234
Date: Tue, 04 Feb 2025 21:30:07 +0000
Message-ID: <375929.rc1941921972@nixpkgs.nixlore.dev>
In-Reply-To: <375929.rc1941797595@nixpkgs.nixlore.dev>
References: <375929@nixpkgs.nixlore.dev> <375929.rc1941797595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375929#discussion_r1941921972
X-GitHub-Login: ners
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/console-setup/package.nix b/pkgs/by-name/co/console-setup/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +    substituteInPlace Fonts/Makefile --replace-fail 'rm -f $(fntdir)/bdf/unifont.bdf' ""
> +  '';
> +
> +  buildPhase = ''
> +    runHook preBuild
> +
> +    make -j$NIX_BUILD_CORES bdf
> +    make -j$NIX_BUILD_CORES build-linux

Great question, I was hoping it would come up because maybe I'm missing something.

The problem is that the `build-linux` target requires files that are not present in the source tree. One such file is `Fonts/unifont.bdf` which I bring from the `unifont` package, and then there's a bunch of DejaVu Mono fonts that we can pull in from the `dejavu_mono` package and convert using `make bdf`.

Unfortunately, the `build-linux` target does not itself depend on `bdf`.

I've tried the following:
 - `makeTargets = [ "bdf" "build-linux" ]`
 - `substituteInPlace rules.mk --replace-fail 'build-common:' 'build-common: bdf'`

Neither works, because Make does not fully finish building the bdf files before trying to run `build-linux`. I assume that's because the `bdf` target is phony.

It does work with `enableParallelBuilding = false;`, but that'd be unfortunate to give up, because the build parallelises wonderfully. Instead of giving up on parallel building, I think it'd be better to fix the dependency somehow.

Another compromise could be `preBuild = "make -j$NIX_BUILD_CORES bdf";`
