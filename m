From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] armagetronad: update 0.4; fix possible problem in installCheckPhase
Date: Tue, 30 Jul 2024 18:19:35 +0000
Message-ID: <316823.c2258941268@nixpkgs.nixlore.dev>
In-Reply-To: <316823@nixpkgs.nixlore.dev>
References: <316823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316823#issuecomment-2258941268
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my case, it's this error.

```log
error: builder for '/nix/store/i5h58awgi0ns0bmpg5zfhzk3bk6vld2c-armagetronad-dedicated-0.2.9.2.3.drv' failed with exit code 2;
       last 25 log lines:
       > g++ -DHAVE_CONFIG_H -I. -I..   -iquote . -iquote ..  -I/nix/store/b23a6vc2nkq9v1vs1g003djakr78h8j3-libxml2-2.13.2-dev/include/libxml2   -iquote ./tools  -iquote ./render -O2 -std=c++11 -Wno-unused-but-set-variable -Wno-unused-private-field -Wno-unused-function -Wno-long-long -c -o render/librender_a-rRender.o `test -f 'render/rRender.cpp' || echo './'`render/rRender.cpp
       > network/nKrawallPrivate.cpp: In static member function 'static int nKrawall::FetchURL(const tString&, const char*, std::ostream&, int)':
       > network/nKrawallPrivate.cpp:461:19: error: 'xmlNanoHTTPOpen' was not declared in this scope
       >   461 |     void * ctxt = xmlNanoHTTPOpen( fullURL.str().c_str(), NULL);
       >       |                   ^~~~~~~~~~~~~~~
       > network/nKrawallPrivate.cpp:467:14: error: 'xmlNanoHTTPReturnCode' was not declared in this scope
       >   467 |     int rc = xmlNanoHTTPReturnCode(ctxt);
       >       |              ^~~~~~~~~~~~~~~~~~~~~
       > network/nKrawallPrivate.cpp:478:15: error: 'xmlNanoHTTPRead' was not declared in this scope
       >   478 |         len = xmlNanoHTTPRead( ctxt, &buf, max );
       >       |               ^~~~~~~~~~~~~~~
       > network/nKrawallPrivate.cpp:483:5: error: 'xmlNanoHTTPClose' was not declared in this scope
       >   483 |     xmlNanoHTTPClose(ctxt);
       >       |     ^~~~~~~~~~~~~~~~
```
