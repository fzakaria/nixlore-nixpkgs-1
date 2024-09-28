From: "crabdancing" <crabdancing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: QIDISlicer
Date: Sat, 28 Sep 2024 18:56:04 +0000
Message-ID: <336869.c2380865187@nixpkgs.nixlore.dev>
In-Reply-To: <336869@nixpkgs.nixlore.dev>
References: <336869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/336869#issuecomment-2380865187
X-GitHub-Login: crabdancing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I took a crack at this, and got as far as this in a standalone flake:

```
error: builder for '/nix/store/hc4hhdxmrrpbs9vvklh9afby7jdn5dd2-qidi-slicer-1.1.6.drv' failed with exit code 2;
       last 10 log lines:
       > make[2]: *** [tests/slic3rutils/CMakeFiles/slic3rutils_tests.dir/build.make:186: tests/slic3rutils/slic3rutils_tests] Error 1
       > make[1]: *** [CMakeFiles/Makefile2:1531: tests/slic3rutils/CMakeFiles/slic3rutils_tests.dir/all] Error 2
       > make[1]: *** Waiting for unfinished jobs....
       > [100%] Linking CXX executable qidi-slicer
       > /nix/store/81xsp348yfgmaan9r5055mcdjfw7a8wc-binutils-2.42/bin/ld: slic3r/liblibslic3r_gui.a(WebView.cpp.o): undefined reference to symbol 'webkit_web_view_run_javascript_finish'
       > /nix/store/81xsp348yfgmaan9r5055mcdjfw7a8wc-binutils-2.42/bin/ld: /nix/store/f4hfbdd3jx3h9ygbsm0f4213ars07dxj-webkitgtk-2.44.3+abi=4.0/lib/libwebkit2gtk-4.0.so.37: error adding symbols: DSO missing from command line
       > collect2: error: ld returned 1 exit status
       > make[2]: *** [src/CMakeFiles/QIDISlicer.dir/build.make:155: src/qidi-slicer] Error 1
       > make[1]: *** [CMakeFiles/Makefile2:673: src/CMakeFiles/QIDISlicer.dir/all] Error 2
       > make: *** [Makefile:146: all] Error 2
       For full logs, run 'nix log /nix/store/hc4hhdxmrrpbs9vvklh9afby7jdn5dd2-qidi-slicer-1.1.6.drv'.
```

Probably the same error @j0hax got. I wonder if anyone with more experience in the C/C++ ecosystem has any ideas what to try?

My code is here: https://github.com/crabdancing/qidi-slicer-nix
