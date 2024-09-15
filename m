From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: `pkgsStatic.perl` (Perl interpreter statically linked to Musl libc)
Date: Sun, 15 Sep 2024 12:36:03 +0000
Message-ID: <295608.c2351573985@nixpkgs.nixlore.dev>
In-Reply-To: <295608@nixpkgs.nixlore.dev>
References: <295608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295608#issuecomment-2351573985
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems fixed in staging (tested on 888bf6922bdb7faee5efffec3d1beffeaf64ef2e):

```
$ nom build .#pkgsStatic.perl
...
$ result/bin/perl -MConfig -E 'say $Config{archname}'
x86_64-linux-thread-multi
...
$ file result/bin/perl
result/bin/perl: ELF 64-bit LSB executable, x86-64, version 1 (SYSV), statically linked, not stripped
```
