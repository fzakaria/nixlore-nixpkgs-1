From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] taglib: 1.13.1 -> 2.0.2
Date: Sat, 14 Dec 2024 22:04:53 +0000
Message-ID: <295648.c2543357793@nixpkgs.nixlore.dev>
In-Reply-To: <295648@nixpkgs.nixlore.dev>
References: <295648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295648#issuecomment-2543357793
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build of easytag fails with this update:
```
src/tags/gio_wrapper.cc:354:36: error: 'ulong' is not a member of 'TagLib'; did you mean 'ulong'?
  354 | GIO_IOStream::removeBlock (TagLib::ulong start, TagLib::ulong len)
      |                                    ^~~~~
/nix/store/wv0igx96mykkhfx7y1rd3iy9i0152h4r-glibc-2.40-36-dev/include/sys/types.h:148:27: note: 'ulong' declared here
  148 | typedef unsigned long int ulong;
      |                           ^~~~~
src/tags/gio_wrapper.cc:354:57: error: 'ulong' is not a member of 'TagLib'; did you mean 'ulong'?
  354 | GIO_IOStream::removeBlock (TagLib::ulong start, TagLib::ulong len)
      |                                                         ^~~~~
/nix/store/wv0igx96mykkhfx7y1rd3iy9i0152h4r-glibc-2.40-36-dev/include/sys/types.h:148:27: note: 'ulong' declared here
  148 | typedef unsigned long int ulong;
      |                           ^~~~~
make[2]: *** [Makefile:2941: src/tags/easytag-gio_wrapper.o] Error 1
make[2]: Leaving directory '/build/easytag-2.4.3'
make[1]: *** [Makefile:3280: all-recursive] Error 1
make[1]: Leaving directory '/build/easytag-2.4.3'
```
