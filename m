From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] zig: commonify & bootstrap
Date: Tue, 30 Jul 2024 13:43:31 +0000
Message-ID: <331011.rc1696991644@nixpkgs.nixlore.dev>
In-Reply-To: <331011.rc1696448472@nixpkgs.nixlore.dev>
References: <331011@nixpkgs.nixlore.dev> <331011.rc1696448472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331011#discussion_r1696991644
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

I understand that this is just vendoring the patch, but I'm not thrilled that it was added in the first place ­— the original author of the upstream PR doesn't seem to be continuing with it, which means that we have to keep this patch around (with the implied maintenance burden on Nixpkgs' Meson maintainers) until somebody else picks it up.  We can add patches to Nixpkgs when they're urgent, when it's not feasible to upstream them, or when it's doing something Nixpkgs-specific, but allowing patches like this, where none of those things are true, means that, for non-maintainers, there's never any incentive to upstream anything, resulting in packages getting more and more complicated until they collapse under their own weight.  For that reason, I think this patch needs to be sorted out upstream, and that we should not keep it around in Nixpkgs in the meantime.  The path to getting it upstream is clear, and doesn't sound like it would be a lot of work.

> I don't see anything about a test suite fix

https://github.com/mesonbuild/meson/pull/12293#issuecomment-1920147570
