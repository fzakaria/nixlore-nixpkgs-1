From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libppd: fix cross build
Date: Sun, 19 Jan 2025 09:36:36 +0000
Message-ID: <370283.rc1921511546@nixpkgs.nixlore.dev>
In-Reply-To: <370283.patch.ce349edfa415@nixpkgs.nixlore.dev>
References: <370283@nixpkgs.nixlore.dev> <370283.patch.ce349edfa415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370283#discussion_r1921511546
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libppd/package.nix b/pkgs/by-name/li/libppd/package.nix
> @@ -28,6 +28,7 @@ stdenv.mkDerivation rec {
>      cups
>    ];
>    buildInputs = [
> +    cups
>      ghostscript
>      libcupsfilters

libcupsfilters doesn't cross compile
```
error: builder for '/nix/store/p3hf0gzdzwnd6bndqkhsx8qcgfzfvs0q-libcupsfilters-aarch64-unknown-linux-gnu-2.1.0.drv' failed with exit code 2;
       last 25 log lines:
       >   CXX      cupsfilters/pdftopdf/libcupsfilters_la-nup.lo
       >   CXX      cupsfilters/pdftopdf/libcupsfilters_la-intervalset.lo
       >   CXX      cupsfilters/pdftopdf/libcupsfilters_la-qpdf-tools.lo
       >   CXX      cupsfilters/pdftopdf/libcupsfilters_la-qpdf-xobject.lo
       >   CXX      cupsfilters/pdftopdf/libcupsfilters_la-qpdf-pdftopdf.lo
       >   CXX      cupsfilters/pdftopdf/libcupsfilters_la-qpdf-cm.lo
       >   CXX      cupsfilters/libcupsfilters_la-pdftoraster.lo
       >   CC       cupsfilters/libcupsfilters_la-pdfutils.lo
       >   CXX      cupsfilters/libcupsfilters_la-pwgtopdf.lo
       >   CC       cupsfilters/libcupsfilters_la-pwgtoraster.lo
       >   CC       cupsfilters/libcupsfilters_la-raster.lo
       >   CC       cupsfilters/libcupsfilters_la-rastertopwg.lo
       >   CC       cupsfilters/libcupsfilters_la-rgb.lo
       >   CC       cupsfilters/libcupsfilters_la-srgb.lo
       >   CC       cupsfilters/libcupsfilters_la-texttopdf.lo
       >   CC       cupsfilters/libcupsfilters_la-texttotext.lo
       >   CC       cupsfilters/libcupsfilters_la-universal.lo
       >   CXXLD    libcupsfilters.la
       > /nix/store/f085mf7y49kn3bhjq6vi0d2vcpqxibqw-aarch64-unknown-linux-gnu-binutils-2.43.1/bin/aarch64-unknown-linux-gnu-ld: cannot find -lcups: No such file or directory
       > collect2: error: ld returned 1 exit status
       > make[2]: *** [Makefile:1506: libcupsfilters.la] Error 1
       > make[2]: Leaving directory '/build/source'
       > make[1]: *** [Makefile:2321: all-recursive] Error 1
       > make[1]: Leaving directory '/build/source'
       > make: *** [Makefile:1181: all] Error 2
       For full logs, run 'nix log /nix/store/p3hf0gzdzwnd6bndqkhsx8qcgfzfvs0q-libcupsfilters-aarch64-unknown-linux-gnu-2.1.0.drv'.
error: 1 dependencies of derivation '/nix/store/jcmfjizzz94rpc6a0ja7dwppbafp56y5-libppd-aarch64-unknown-linux-gnu-2.1.0.drv' failed to build
```
