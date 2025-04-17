From: "3pleX-dev" <3pleX-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unreproducible Package: libsForQt5.qtwebengine.out
Date: Thu, 17 Apr 2025 11:07:09 +0000
Message-ID: <393832.c2812526739@nixpkgs.nixlore.dev>
In-Reply-To: <393832@nixpkgs.nixlore.dev>
References: <393832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393832#issuecomment-2812526739
X-GitHub-Login: 3pleX-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ouch! Was that building just qtwebengine, or did it want to rebuild other artifacts as well? Was it really the 'build' step that was so slow or was downloading the dependencies a significant part of it?

I lost the previous logs, not sure what step took the longest but now I'm running again and it looks like it's the buildPhase that's taking.
```sh
[1597/24855] ACTION //base:build_date(/build/source/src/toolchain:target)chain:target)Kvent.pbzero.o.oKKo.oro.o[Ke/src/toolchain:target)
/build/source/src/core/release/../../3rdparty/chromium/build/write_build_date_header.py:19: DeprecationWarning: datetime.datetime.utcfromtimestamp() is deprecated and scheduled for removal in a future version. Use timezone-aware objects to represent datetimes in UTC: datetime.datetime.fromtimestamp(timestamp, datetime.UTC).
  date = datetime.datetime.utcfromtimestamp(int(args.timestamp))
[1793/24855] CXX obj/third_party/icu/bundled_icui18n/decNumber.oion-string-to-double.octors.o[Kpl.o[Ke-copy.stamp
../../3rdparty/chromium/third_party/icu/source/i18n/decNumber.cpp: In function 'decNumber* uprv_decNumberLog10_67(decNumber*, const decNumber*, decContext*)':
../../3rdparty/chromium/third_party/icu/source/i18n/decNumber.cpp:1528:14: warning: writing 1 byte into a region of size 0 [-Wstringop-overflow=]
 1528 |     w->lsu[1]=1; w->lsu[0]=0;           /* ..  */
      |     ~~~~~~~~~^~
In file included from ../../3rdparty/chromium/third_party/icu/source/i18n/decNumber.cpp:184:
../../3rdparty/chromium/third_party/icu/source/i18n/decNumber.h:89:19: note: at offset 1 into destination object 'decNumber::lsu' of size 1
   89 |     decNumberUnit lsu[DECNUMUNITS];
      |                   ^~~
../../3rdparty/chromium/third_party/icu/source/i18n/decNumber.cpp:1528:14: warning: writing 1 byte into a region of size 0 [-Wstringop-overflow=]
 1528 |     w->lsu[1]=1; w->lsu[0]=0;           /* ..  */
      |     ~~~~~~~~~^~
../../3rdparty/chromium/third_party/icu/source/i18n/decNumber.h:89:19: note: at offset 1 into destination object 'decNumber::lsu' of size 1
   89 |     decNumberUnit lsu[DECNUMUNITS];
```
Not sure what's happening here but it looks like it's building Chromium and the build system is churning through thousands of files. Currently in 1793/24855
