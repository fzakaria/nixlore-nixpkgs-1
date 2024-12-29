From: "theorangepotato" <theorangepotato@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: Evolution and perl-5.40.0
Date: Sun, 29 Dec 2024 19:09:44 +0000
Message-ID: <369015.c2564815490@nixpkgs.nixlore.dev>
In-Reply-To: <369015@nixpkgs.nixlore.dev>
References: <369015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369015#issuecomment-2564815490
X-GitHub-Login: theorangepotato
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am running on commit 634fd4680144.

Here is the build log after running `nix-build '<nixpkgs>' --attr evolution --show-trace`. Let me know if there's another build log you'd prefer.

Build Log
```
these 4 derivations will be built:
  /nix/store/k44kb3si4widx2m7df2s8s0qbhxhgan6-perl5.40.0-Net-IDN-Encode-2.500.drv
  /nix/store/9afl1j8jldimg96qw5g6q37n88va3vb7-perl5.40.0-Mail-DMARC-1.20230215.drv
  /nix/store/if5420w99gq5jx9g03nmw6ni0v4rc04f-perl5.40.0-SpamAssassin-4.0.1.drv
  /nix/store/kpzygnx4b6ys9cwbans0wzjdnpk66pff-evolution-3.54.2.drv
building '/nix/store/k44kb3si4widx2m7df2s8s0qbhxhgan6-perl5.40.0-Net-IDN-Encode-2.500.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/1j5xcpb25i1i7hc60gccimnfr72b5z3p-Net-IDN-Encode-2.500.tar.gz
source root is Net-IDN-Encode-2.500
setting SOURCE_DATE_EPOCH to timestamp 1538785687 of file Net-IDN-Encode-2.500/t/xtra_pp.t
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
patching ./eg/hello_idn_email.pl...
patching ./eg/hello_idn.pl...
Checking if your kit is complete...
Looks good
Generating a Unix-style Makefile
Writing Makefile for Net::IDN::Encode
Writing MYMETA.yml and MYMETA.json
no configure script, doing nothing
Running phase: buildPhase
Created MYMETA.yml and MYMETA.json
Creating new 'Build' script for 'Net-IDN-Encode' version '2.500'
Building Net-IDN-Encode
gcc -I/nix/store/1i003ijlh9i0mzp6alqby5hg3090pjdx-perl-5.40.0/lib/perl5/5.40.0/x86_64-linux-thread-multi/CORE '-DVERSION="2.500"' '-DXS_VERSION="2.500"' -fPIC -c -D_REENTRANT -D_GNU_SOURCE -fwrapv -fno-strict-aliasing -pipe -fstack-protector-strong -I/no-such-path/include -D_LARGEFILE_SOURCE '-D_FILE_OFFSET_BITS=64' -O2 -o lib/Net/IDN/Punycode.o lib/Net/IDN/Punycode.c
lib/Net/IDN/Punycode.xs: In function 'XS_Net__IDN__Punycode_decode_punycode':
lib/Net/IDN/Punycode.xs:256:19: error: implicit declaration of function 'uvuni_to_utf8_flags'; did you mean 'uvchr_to_utf8_flags'? [8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Wimplicit-function-declaration8;;]
  256 |                   uvuni_to_utf8_flags((U8*)skip_p, n, UNICODE_ALLOW_ANY);
      |                   ^~~~~~~~~~~~~~~~~~~
      |                   uvchr_to_utf8_flags
error building lib/Net/IDN/Punycode.o from 'lib/Net/IDN/Punycode.c' at /nix/store/1i003ijlh9i0mzp6alqby5hg3090pjdx-perl-5.40.0/lib/perl5/5.40.0/ExtUtils/CBuilder/Base.pm line 185.
error: builder for '/nix/store/k44kb3si4widx2m7df2s8s0qbhxhgan6-perl5.40.0-Net-IDN-Encode-2.500.drv' failed with exit code 2;
       last 25 log lines:
       > unpacking source archive /nix/store/1j5xcpb25i1i7hc60gccimnfr72b5z3p-Net-IDN-Encode-2.500.tar.gz
       > source root is Net-IDN-Encode-2.500
       > setting SOURCE_DATE_EPOCH to timestamp 1538785687 of file Net-IDN-Encode-2.500/t/xtra_pp.t
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > patching ./eg/hello_idn_email.pl...
       > patching ./eg/hello_idn.pl...
       > Checking if your kit is complete...
       > Looks good
       > Generating a Unix-style Makefile
       > Writing Makefile for Net::IDN::Encode
       > Writing MYMETA.yml and MYMETA.json
       > no configure script, doing nothing
       > Running phase: buildPhase
       > Created MYMETA.yml and MYMETA.json
       > Creating new 'Build' script for 'Net-IDN-Encode' version '2.500'
       > Building Net-IDN-Encode
       > gcc -I/nix/store/1i003ijlh9i0mzp6alqby5hg3090pjdx-perl-5.40.0/lib/perl5/5.40.0/x86_64-linux-thread-multi/CORE '-DVERSION="2.500"' '-DXS_VERSION="2.500"' -fPIC -c -D_REENTRANT -D_GNU_SOURCE -fwrapv -fno-strict-aliasing -pipe -fstack-protector-strong -I/no-such-path/include -D_LARGEFILE_SOURCE '-D_FILE_OFFSET_BITS=64' -O2 -o lib/Net/IDN/Punycode.o lib/Net/IDN/Punycode.c
       > lib/Net/IDN/Punycode.xs: In function 'XS_Net__IDN__Punycode_decode_punycode':
       > lib/Net/IDN/Punycode.xs:256:19: error: implicit declaration of function 'uvuni_to_utf8_flags'; did you mean 'uvchr_to_utf8_flags'? [8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Wimplicit-function-declaration8;;]
       >   256 |                   uvuni_to_utf8_flags((U8*)skip_p, n, UNICODE_ALLOW_ANY);
       >       |                   ^~~~~~~~~~~~~~~~~~~
       >       |                   uvchr_to_utf8_flags
       > error building lib/Net/IDN/Punycode.o from 'lib/Net/IDN/Punycode.c' at /nix/store/1i003ijlh9i0mzp6alqby5hg3090pjdx-perl-5.40.0/lib/perl5/5.40.0/ExtUtils/CBuilder/Base.pm line 185.
       For full logs, run 'nix log /nix/store/k44kb3si4widx2m7df2s8s0qbhxhgan6-perl5.40.0-Net-IDN-Encode-2.500.drv'.
error: 1 dependencies of derivation '/nix/store/9afl1j8jldimg96qw5g6q37n88va3vb7-perl5.40.0-Mail-DMARC-1.20230215.drv' failed to build
error: 1 dependencies of derivation '/nix/store/if5420w99gq5jx9g03nmw6ni0v4rc04f-perl5.40.0-SpamAssassin-4.0.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/kpzygnx4b6ys9cwbans0wzjdnpk66pff-evolution-3.54.2.drv' failed to build
```
