From: "snrubthinks" <snrubthinks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: envision: Cannot build any profile outside of WiVRn
Date: Fri, 07 Feb 2025 04:23:07 +0000
Message-ID: <378252.c2641916362@nixpkgs.nixlore.dev>
In-Reply-To: <378252@nixpkgs.nixlore.dev>
References: <378252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/378252#issuecomment-2641916362
X-GitHub-Login: snrubthinks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found this comment and option on the envision [gitlab](https://gitlab.com/gabmus/envision#dependency-checker-erroneously-reports-missing-dependencies):

    Dependency checker erroneously reports missing dependencies

    You can use the --skip-dependency-check option to disable dependency checking.

which seems to be the case with this package, as there have been never ending new issues with this.

Indeed, got past the `mesa-common-dev` error with that option although there's an issue with lz4 once it gets to the compilation phase.

EDIT: For wmr, that is. From a quick test it seems the package also needs `lz4` as a build input, and not just `lz4.dev`. 
EDIT 2: Error with libtiff when building wmr target:

``` 
/nix/store/a1cr17kwgakznfw4pp8paw8yv189ikk5-binutils-2.43.1/bin/ld: thirdparty/Pangolin/libpango_image.a(image_io_tiff.cpp.o): undefined reference to symbol 'TIFFOpen@@LIBTIFF_4.0'
/nix/store/a1cr17kwgakznfw4pp8paw8yv189ikk5-binutils-2.43.1/bin/ld: /usr/lib/libtiff.so.6: error adding symbols: DSO missing from command line
```
