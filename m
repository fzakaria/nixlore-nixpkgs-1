From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] zig: commonify & bootstrap
Date: Wed, 31 Jul 2024 23:36:48 +0000
Message-ID: <331011.rc1699213696@nixpkgs.nixlore.dev>
In-Reply-To: <331011.rc1696448472@nixpkgs.nixlore.dev>
References: <331011@nixpkgs.nixlore.dev> <331011.rc1696448472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331011#discussion_r1699213696
X-GitHub-Login: RossComputerGuy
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

Yeah it looks like I'll need to pull in the CC wrapper for the tests to perform correctly.
