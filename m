From: "ners" <ners@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] console-setup: init at 1.234
Date: Tue, 04 Feb 2025 21:53:32 +0000
Message-ID: <375929.rc1941951441@nixpkgs.nixlore.dev>
In-Reply-To: <375929.rc1941797595@nixpkgs.nixlore.dev>
References: <375929@nixpkgs.nixlore.dev> <375929.rc1941797595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375929#discussion_r1941951441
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

Side note: I don't think `buildTargets` and `makeTargets` are actually used; I can't see them referenced anywhere in `pkgs/stdenv`.

If I set them to a non-existent target, e.g. `"foobar"`, the build does not fail.
