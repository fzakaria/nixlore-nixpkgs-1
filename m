From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sqlite: 3.48.0 -> 3.50.1
Date: Tue, 15 Apr 2025 05:09:59 +0000
Message-ID: <398702.c2803821428@nixpkgs.nixlore.dev>
In-Reply-To: <398702@nixpkgs.nixlore.dev>
References: <398702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398702#issuecomment-2803821428
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Static build fails to build:

```
$ nix build github:NixOS/nixpkgs/pull/398702/merge#pkgsStatic.sqlite -L
sqlite-static-x86_64-unknown-linux-musl> Running phase: unpackPhase
sqlite-static-x86_64-unknown-linux-musl> unpacking source archive /nix/store/3inhnvnzbsxxcgnrqhsmzwgjx7hnbzml-sqlite-autoconf-3490100.tar.gz
sqlite-static-x86_64-unknown-linux-musl> source root is sqlite-autoconf-3490100
sqlite-static-x86_64-unknown-linux-musl> setting SOURCE_DATE_EPOCH to timestamp 1739887791 of file "sqlite-autoconf-3490100/tea/win/targets.vc"
sqlite-static-x86_64-unknown-linux-musl> Running phase: patchPhase
sqlite-static-x86_64-unknown-linux-musl> Running phase: updateAutotoolsGnuConfigScriptsPhase
sqlite-static-x86_64-unknown-linux-musl> Running phase: updateAutotoolsGnuConfigScriptsPhase
sqlite-static-x86_64-unknown-linux-musl> Running phase: configurePhase
sqlite-static-x86_64-unknown-linux-musl> patching script interpreter paths in configure
sqlite-static-x86_64-unknown-linux-musl> configure: interpreter directive changed from "#!/bin/sh" to "/nix/store/9nw8b61s8lfdn8fkabxhbz0s775gjhbr-bash-5.2p37/bin/sh"
sqlite-static-x86_64-unknown-linux-musl> patching script interpreter paths in ./configure
sqlite-static-x86_64-unknown-linux-musl> configure flags: --prefix=/nix/store/15lx7pcdsfl9jhfk4kgdzmhk1bhsk2rq-sqlite-static-x86_64-unknown-linux-musl-3.49.1 --bindir=\$\(bin\)/bin --includedir=\$\(dev\)/include --libdir=\$\(out\)/lib --disable-readline --enable-static --disable-shared --disable-shared --build=x86_64-unknown-linux-gnu --host=x86_64-unknown-linux-musl
sqlite-static-x86_64-unknown-linux-musl> No installed jimsh or tclsh, building local bootstrap jimsh0
sqlite-static-x86_64-unknown-linux-musl> No working C compiler found. Tried cc and gcc.
```
