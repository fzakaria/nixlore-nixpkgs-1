From: "Rhys-T" <Rhys-T@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: `perlPackages.ImageMagick` - version/test mismatch with main `imagemagick` package
Date: Tue, 07 Jan 2025 18:50:22 +0000
Message-ID: <371857.c2576002849@nixpkgs.nixlore.dev>
In-Reply-To: <371857@nixpkgs.nixlore.dev>
References: <371857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371857#issuecomment-2576002849
X-GitHub-Login: Rhys-T
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just attempted this. The `Makefile.PL` script doesn't exist in the main ImageMagick archive, but is instead generated from [`Makefile.PL.in`](https://github.com/ImageMagick/ImageMagick/blob/main/PerlMagick/Makefile.PL.in) by `./configure` in the top level directory. Here's what I have so far:

```nix
  ImageMagick = buildPerlPackage rec {
    pname = "Image-Magick";
    inherit (pkgs.imagemagick) version src;
    sourceRoot = "source/PerlMagick";
    buildInputs = [ pkgs.imagemagick ];
    preConfigure =
      ''
        pushd ..
        chmod -R +rwX .
        ./configure
        popd
        sed -i -e 's|my \$INC_magick = .*|my $INC_magick = "-I${pkgs.imagemagick.dev}/include/ImageMagick";|' Makefile.PL
      '';
    meta = {
      description = "Objected-oriented Perl interface to ImageMagick. Use it to read, manipulate, or write an image or image sequence from within a Perl script";
      license = with lib.licenses; [ imagemagick ];
    };
  };
```

But it just gets:
```
[…]
configurePhase completed in 1 minutes 54 seconds
Running phase: buildPhase
build flags: SHELL=/nix/store/45a4hms3bsmk23bzn0g0qfn663izq3f8-bash-5.2p37/bin/bash
cp Magick.pm blib/lib/Image/Magick.pm
make[1]: Entering directory '/private/tmp/nix-build-perl5.40.0-Image-Magick-7.1.1-43.drv-1/source/PerlMagick/default'
cp Magick.pm ../blib/lib/Image/Magick.pm
Manifying 1 pod document
make[1]: Leaving directory '/private/tmp/nix-build-perl5.40.0-Image-Magick-7.1.1-43.drv-1/source/PerlMagick/default'
make[1]: Entering directory '/private/tmp/nix-build-perl5.40.0-Image-Magick-7.1.1-43.drv-1/source/PerlMagick/quantum'
make[1]: *** No rule to make target 'Q16HDRI.pm', needed by 'pm_to_blib'.  Stop.
make[1]: Leaving directory '/private/tmp/nix-build-perl5.40.0-Image-Magick-7.1.1-43.drv-1/source/PerlMagick/quantum'
make: *** [Makefile:540: subdirs] Error 2
error: builder for '/nix/store/sgdmy4j8r7d8mc9dmyq3ayvy36mcqzks-perl5.40.0-Image-Magick-7.1.1-43.drv' failed with exit code 2;
       last 25 log lines:
       > Please inform the author.
       > Warning (mostly harmless): No library found for -lMagickCore-7.Q16HDRI
       > Warning (mostly harmless): No library found for -lm
       > Warning (mostly harmless): No library found for -lMagickCore-7.Q16HDRI
       > Warning (mostly harmless): No library found for -lm
       > Writing MYMETA.yml and MYMETA.json
       > Warning (mostly harmless): No library found for -lMagickCore-7.Q16HDRI
       > Warning (mostly harmless): No library found for -lm
       > Writing MYMETA.yml and MYMETA.json
       > Generating a Unix-style Makefile
       > Writing Makefile for Image::Magick
       > Writing MYMETA.yml and MYMETA.json
       > no configure script, doing nothing
       > configurePhase completed in 1 minutes 54 seconds
       > Running phase: buildPhase
       > build flags: SHELL=/nix/store/45a4hms3bsmk23bzn0g0qfn663izq3f8-bash-5.2p37/bin/bash
       > cp Magick.pm blib/lib/Image/Magick.pm
       > make[1]: Entering directory '/private/tmp/nix-build-perl5.40.0-Image-Magick-7.1.1-43.drv-1/source/PerlMagick/default'
       > cp Magick.pm ../blib/lib/Image/Magick.pm
       > Manifying 1 pod document
       > make[1]: Leaving directory '/private/tmp/nix-build-perl5.40.0-Image-Magick-7.1.1-43.drv-1/source/PerlMagick/default'
       > make[1]: Entering directory '/private/tmp/nix-build-perl5.40.0-Image-Magick-7.1.1-43.drv-1/source/PerlMagick/quantum'
       > make[1]: *** No rule to make target 'Q16HDRI.pm', needed by 'pm_to_blib'.  Stop.
       > make[1]: Leaving directory '/private/tmp/nix-build-perl5.40.0-Image-Magick-7.1.1-43.drv-1/source/PerlMagick/quantum'
       > make: *** [Makefile:540: subdirs] Error 2
       For full logs, run 'nix-store -l /nix/store/sgdmy4j8r7d8mc9dmyq3ayvy36mcqzks-perl5.40.0-Image-Magick-7.1.1-43.drv'.
```

The `Q16HDRI.pm` module it's referring to doesn't even seem to exist in the official PerlMagick tarballs (which apparently are [here](https://imagemagick.org/archive/perl/), but even that only goes up to 7.1.1-38). Unfortunately, I'm not familiar enough with either Perl packaging or ImageMagick to know what to try next. (Does anyone know how the official tarballs are generated? I couldn't find a script for it in [the ImageMagick repo](https://github.com/ImageMagick/ImageMagick).)
