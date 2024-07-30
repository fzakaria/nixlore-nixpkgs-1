From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] zig: commonify & bootstrap
Date: Tue, 30 Jul 2024 07:22:10 +0000
Message-ID: <331011.rc1696448472@nixpkgs.nixlore.dev>
In-Reply-To: <331011@nixpkgs.nixlore.dev>
References: <331011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331011#discussion_r1696448472
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/meson/package.nix b/pkgs/by-name/me/meson/package.nix
> @@ -90,15 +90,10 @@ python3.pkgs.buildPythonApplication rec {
> [...]
>      # https://github.com/mesonbuild/meson/pull/12293
> -    (fetchpatch {
> -      name = "linker-support-zig-cc.patch";
> -      url = "https://github.com/mesonbuild/meson/pull/12293/commits/2baae244c995794d9addfe6ed924dfa72f01be82.patch";
> -      hash = "sha256-dDOmSRBKl/gs7I3kmLXIyQk3zsOdlaYov72pPSel4+I=";
> -    })
> -  ];
> +    ./linker-support-zig-cc.patch;

Why are we patching this in Nixpkgs at all instead of fixing it properly upstream?  My read of the upstream PR was that upstream was responsive and interested, and that there was just the small issue of getting the test suite fixed left to do, and upstream had even provided a hint for how to do that.
