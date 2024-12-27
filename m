From: "rjeli" <rjeli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: octavePackages.ltfat (darwin)
Date: Fri, 27 Dec 2024 03:40:28 +0000
Message-ID: <368187.c2563281089@nixpkgs.nixlore.dev>
In-Reply-To: <368187@nixpkgs.nixlore.dev>
References: <368187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368187#issuecomment-2563281089
X-GitHub-Login: rjeli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, adding `-L$(shell $(MKOCTFILE) -p OCTLIBDIR)` to `LDFLAGS` in `Makefile_unix` fixes it

```sh
bash-5.2$ ls `mkoctfile -p LIBDIR`
octave	pkgconfig
bash-5.2$ ls `mkoctfile -p OCTLIBDIR`
liboctave.11.dylib  liboctave.dylib  liboctave.la  liboctinterp.12.dylib  liboctinterp.dylib  liboctinterp.la  oct  site
```

Maybe the layout is different on linux? weird. Not sure whether this would be considered an upstream issue
