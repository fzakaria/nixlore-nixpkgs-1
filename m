From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: `perlPackages.ImageMagick` - version/test mismatch with main `imagemagick` package
Date: Wed, 08 Jan 2025 12:44:08 +0000
Message-ID: <371857.c2577585924@nixpkgs.nixlore.dev>
In-Reply-To: <371857@nixpkgs.nixlore.dev>
References: <371857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371857#issuecomment-2577585924
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It turns out, that `Q16HDRI.pm` is generated from `quantum.pm` by `make`. I was able to compile the module with the following expression:
```nix
  ImageMagick = buildPerlPackage rec {
    pname = "Image-Magick";
    inherit (pkgs.imagemagick) version src;
    sourceRoot = "${src.name}/PerlMagick";
    buildInputs = [ pkgs.imagemagick ];
    preConfigure =
      ''
        pushd ..
        chmod -R +rwX .
        ./configure --with-perl
        make perl-quantum-sources
        popd
      '';
    meta = {
      description = "Objected-oriented Perl interface to ImageMagick. Use it to read, manipulate, or write an image or image sequence from within a Perl script";
      license = with lib.licenses; [ imagemagick ];
    };
  };
```
@Rhys-T Do you want to prepare a PR with it?
