From: "leftshift" <leftshift@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: raptor
Date: Wed, 25 Dec 2024 14:40:54 +0000
Message-ID: <368134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368134
X-GitHub-Login: leftshift
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. build raptor on on current nixpkgs-unstable de1864217bfa9b5845f465e771e0ecb48b30e02d

## Build log

Build Log
```
error: builder for '/nix/store/l5fiiqlwhzmnar426s18aq55wfizx977-raptor-1.4.21.drv' failed with exit code 2;
       last 25 log lines:
       > #        source='raptor_rdfxml.c' object='raptor_rdfxml.lo' libtool=yes
       > /nix/store/rm5cm7wk2a6y17gz52ymh39d5fzai2lv-bash-5.2p37/bin/bash ../libtool  --tag=CC   --mode=compile gcc -DHAVE_CONFIG_H -I.   -DLIBRDFA_IN_RAPTOR -I../librdfa -DRAPTOR_INTERNAL=1 -DRAPTOR_V2_EXPERIMENTAL=1 -I/nix/store/kl65i2siy14iwm04hb79pka8kx4z77vg-libxml2-2.13.5-dev/include/libxml2  -I/nix/store/kjri2i96wsg99wqd4yaj50rdjh3hz531-curl-8.11.0-dev/include  -g -O2 -c -o raptor_rdfxml.lo raptor_rdfxml.c
       > libtool: compile:  gcc -DHAVE_CONFIG_H -I. -DLIBRDFA_IN_RAPTOR -I../librdfa -DRAPTOR_INTERNAL=1 -DRAPTOR_V2_EXPERIMENTAL=1 -I/nix/store/kl65i2siy14iwm04hb79pka8kx4z77vg-libxml2-2.13.5-dev/include/libxml2 -I/nix/store/kjri2i96wsg99wqd4yaj50rdjh3hz531-curl-8.11.0-dev/include -g -O2 -c raptor_rdfxml.c  -fPIC -DPIC -o .libs/raptor_rdfxml.o
       > \
       > #        source='raptor_sax2.c' object='raptor_sax2.lo' libtool=yes
       > /nix/store/rm5cm7wk2a6y17gz52ymh39d5fzai2lv-bash-5.2p37/bin/bash ../libtool  --tag=CC   --mode=compile gcc -DHAVE_CONFIG_H -I.   -DLIBRDFA_IN_RAPTOR -I../librdfa -DRAPTOR_INTERNAL=1 -DRAPTOR_V2_EXPERIMENTAL=1 -I/nix/store/kl65i2siy14iwm04hb79pka8kx4z77vg-libxml2-2.13.5-dev/include/libxml2  -I/nix/store/kjri2i96wsg99wqd4yaj50rdjh3hz531-curl-8.11.0-dev/include  -g -O2 -c -o raptor_sax2.lo raptor_sax2.c
       > libtool: compile:  gcc -DHAVE_CONFIG_H -I. -DLIBRDFA_IN_RAPTOR -I../librdfa -DRAPTOR_INTERNAL=1 -DRAPTOR_V2_EXPERIMENTAL=1 -I/nix/store/kl65i2siy14iwm04hb79pka8kx4z77vg-libxml2-2.13.5-dev/include/libxml2 -I/nix/store/kjri2i96wsg99wqd4yaj50rdjh3hz531-curl-8.11.0-dev/include -g -O2 -c raptor_sax2.c  -fPIC -DPIC -o .libs/raptor_sax2.o
       > raptor_sax2.c: In function 'raptor_sax2_parse_start':
       > raptor_sax2.c:487:29: error: passing argument 2 of 'xmlSetStructuredErrorFunc' from incompatible pointer type [8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wincompatible-pointer-types-Wincompatible-pointer-types8;;]
       >   487 |                             raptor_libxml_xmlStructuredErrorFunc);
       >       |                             ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
       >       |                             |
       >       |                             void (*)(void *, xmlError *) {aka void (*)(void *, struct _xmlError *)}
       > In file included from /nix/store/kl65i2siy14iwm04hb79pka8kx4z77vg-libxml2-2.13.5-dev/include/libxml2/libxml/valid.h:16,
       >                  from /nix/store/kl65i2siy14iwm04hb79pka8kx4z77vg-libxml2-2.13.5-dev/include/libxml2/libxml/parser.h:20,
       >                  from raptor_internal.h:198,
       >                  from raptor_sax2.c:48:
       > /nix/store/kl65i2siy14iwm04hb79pka8kx4z77vg-libxml2-2.13.5-dev/include/libxml2/libxml/xmlerror.h:905:57: note: expected 'xmlStructuredErrorFunc' {aka 'void (*)(void *, const struct _xmlError *)'} but argument is of type 'void (*)(void *, xmlError *)' {aka 'void (*)(void *, struct _xmlError *)'}
       >   905 |                                  xmlStructuredErrorFunc handler);
       >       |                                  ~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~
       > make[2]: *** [Makefile:694: raptor_sax2.lo] Error 1
       > make[2]: Leaving directory '/build/raptor-1.4.21/src'
       > make[1]: *** [Makefile:468: all] Error 2
       > make[1]: Leaving directory '/build/raptor-1.4.21/src'
       > make: *** [Makefile:409: all-recursive] Error 1

```
## Additional context

This seems to be related to the update to GCC 14. This likely either needs a patch to the raptor source or overriding of the GCC build config.

## Metadata

## Notify maintainers

@MarcWeber

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/368134
