From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: fakeroot (on darwin)
Date: Wed, 21 Aug 2024 21:20:56 +0000
Message-ID: <336344.c2303033732@nixpkgs.nixlore.dev>
In-Reply-To: <336344@nixpkgs.nixlore.dev>
References: <336344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/336344#issuecomment-2303033732
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like a bad UTF-8 input:
```
/private/tmp/nix-build-fakeroot-1.32.2.drv-0/source/doc /private/tmp/nix-build-fakeroot-1.32.2.drv-0/source
 (97 entries)
Malformed encoding while reading from file 
/private/tmp/nix-build-fakeroot-1.32.2.drv-0/source/doc/../doc/po4a/addendum
.1.es with charset UTF-8: UTF-8 "\xF3" does not map to Unicode at 
/nix/store/zav1d1llficb5fm9di820lwk3f9qhgms-perl5.38.2-po4a-0.71/lib/perl5/s
ite_perl/Locale/Po4a/TransTractor.pm line 619.
```
It is in `ISO8859-1`:
```
$ cat ./doc/po4a/addendum.1.es | iconv -f ISO8859-1 -t UTF-8
PO4A-HEADER:mode=after;position=AUTORES;beginboundary=.SH
.SH TRADUCTOR
Traducción de Rubén Porras Campo <debian\-l10n\-spanish@lists.debian.org>
```
