From: "Rhys-T" <Rhys-T@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: `perlPackages.ImageMagick` - version/test mismatch with main `imagemagick` package
Date: Wed, 08 Jan 2025 16:30:40 +0000
Message-ID: <371857.c2578108565@nixpkgs.nixlore.dev>
In-Reply-To: <371857@nixpkgs.nixlore.dev>
References: <371857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371857#issuecomment-2578108565
X-GitHub-Login: Rhys-T
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One thing I'm still working on figuring out is whether we need to pass any of the `configureFlags` from `imagemagick` and/or the generic `configurePhase`. Would any of them have any effect on the PerlMagick part? Or does it get all the info it needs from the ImageMagick libraries at runtime?

On a possibly related note:
```sh
sed -i -e 's|my \$INC_magick = .*|my $INC_magick = "-I${pkgs.imagemagick.dev}/include/ImageMagick";|' Makefile.PL
```
was from the current derivation. I guess it probably isn't strictly needed, since the headers in `src` will always be the same version as in `imagemagick` now. I had left it just to be on the safe side.
