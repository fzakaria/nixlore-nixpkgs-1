From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] zig: commonify & bootstrap
Date: Wed, 25 Sep 2024 14:38:42 +0000
Message-ID: <331011.rc1775363729@nixpkgs.nixlore.dev>
In-Reply-To: <331011.rc1774766210@nixpkgs.nixlore.dev>
References: <331011@nixpkgs.nixlore.dev> <331011.rc1774766210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331011#discussion_r1775363729
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/meson/package.nix b/pkgs/by-name/me/meson/package.nix
> @@ -87,11 +87,10 @@ python3.pkgs.buildPythonApplication rec {
> [...]
> -      name = "linker-support-zig-cc.patch";
> -      url = "https://github.com/mesonbuild/meson/pull/12293/commits/2baae244c995794d9addfe6ed924dfa72f01be82.patch";
> -      hash = "sha256-dDOmSRBKl/gs7I3kmLXIyQk3zsOdlaYov72pPSel4+I=";
> -    })
> +    ./linker-support-zig-cc.patch
> +    # Fix meson's tests for zig's linker
> +    # https://github.com/mesonbuild/meson/pull/13493
> +    ./linker-support-zig-cc-tests.patch

Yeah.  (But it's also fine to just drop this change and wait for the next Meson upgrade at this point, if you prefer.)
