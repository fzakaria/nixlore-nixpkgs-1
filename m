From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] console-setup: init at 1.234
Date: Thu, 20 Feb 2025 10:34:53 +0000
Message-ID: <375929.rc1963306275@nixpkgs.nixlore.dev>
In-Reply-To: <375929.rc1941797595@nixpkgs.nixlore.dev>
References: <375929@nixpkgs.nixlore.dev> <375929.rc1941797595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375929#discussion_r1963306275
X-GitHub-Login: SuperSandro2000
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

> Another compromise could be preBuild = "make -j$NIX_BUILD_CORES bdf";

I think that's the best solution we have here without bending ourselves backwards.
