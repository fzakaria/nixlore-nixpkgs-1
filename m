From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: octavePackages.ltfat (darwin)
Date: Fri, 27 Dec 2024 11:24:44 +0000
Message-ID: <368187.c2563601215@nixpkgs.nixlore.dev>
In-Reply-To: <368187@nixpkgs.nixlore.dev>
References: <368187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368187#issuecomment-2563601215
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yeah, adding `-L$(shell $(MKOCTFILE) -p OCTLIBDIR)` to `LDFLAGS` in `Makefile_unix` fixes it
> 
> ```shell
> bash-5.2$ ls `mkoctfile -p LIBDIR`
> octave	pkgconfig
> bash-5.2$ ls `mkoctfile -p OCTLIBDIR`
> liboctave.11.dylib  liboctave.dylib  liboctave.la  liboctinterp.12.dylib  liboctinterp.dylib  liboctinterp.la  oct  site
> ```
> 
> Maybe the layout is different on linux? weird. Not sure whether this would be considered an upstream issue

I think because octave is compiled with `--enable-link-all-dependencies` on darwin -- which seems like it was the default but then reverted https://github.com/gnu-octave/octave/commit/d4479bd8aef35911e07851ef3aee89ef3954604b so perhaps it should also be removed for nixpkgs?

https://savannah.gnu.org/bugs/?55367

says that home-brew used the flag too but it looks like they removed it:
https://github.com/Homebrew/homebrew-core/blob/f2f1efa3bf01f48abf86a27a203b3b3b99739733/Formula/o/octave.rb#L86-L108


here's where it was added to nixpkgs: https://github.com/NixOS/nixpkgs/pull/83185 (when macOS support added)

flag removed from hombrew https://github.com/Homebrew/homebrew-core/commit/a01651b19e4babace008b7dd94899807f1818116
