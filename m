From: "jkachmar" <jkachmar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onnxruntime: 1.16.3 -> 1.18.0
Date: Fri, 14 Jun 2024 17:53:06 +0000
Message-ID: <319137.c2168501686@nixpkgs.nixlore.dev>
In-Reply-To: <319137@nixpkgs.nixlore.dev>
References: <319137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319137#issuecomment-2168501686
X-GitHub-Login: jkachmar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

okay looks like there are some failures with `clog` so i'm going to have to actually test this out more on nixpkgs-24.05:
```
make[2]: *** [CMakeFiles/clog-test.dir/build.make:76: CMakeFiles/clog-test.dir/test/clog.cc.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:111: CMakeFiles/clog-test.dir/all] Error 2
make: *** [Makefile:146: all] Error 2
error: builder for '/nix/store/2kh962g19v3yglcadnjy2i71yaabivzz-clog-3c8b153.drv' failed with exit code 2;
       last 10 log lines:
       > /nix/store/8l47dmnifglj4lrwxsjf08jf1qzmbh1m-gtest-1.14.0-dev/include/gtest/gtest.h: At global scope:
       > /nix/store/8l47dmnifglj4lrwxsjf08jf1qzmbh1m-gtest-1.14.0-dev/include/gtest/gtest.h:302:30: error: 'std::enable_if_t' has not been declared
       >   302 |   template <typename T, std::enable_if_t<std::is_convertible<T, int64_t>::value,
       >       |                              ^~~~~~~~~~~
       > /nix/store/8l47dmnifglj4lrwxsjf08jf1qzmbh1m-gtest-1.14.0-dev/include/gtest/gtest.h:302:41: error: expected '>' before '<' token
       >   302 |   template <typename T, std::enable_if_t<std::is_convertible<T, int64_t>::value,
       >       |                                         ^
       > make[2]: *** [CMakeFiles/clog-test.dir/build.make:76: CMakeFiles/clog-test.dir/test/clog.cc.o] Error 1
       > make[1]: *** [CMakeFiles/Makefile2:111: CMakeFiles/clog-test.dir/all] Error 2
       > make: *** [Makefile:146: all] Error 2
       For full logs, run 'nix log /nix/store/2kh962g19v3yglcadnjy2i71yaabivzz-clog-3c8b153.drv'.
```
