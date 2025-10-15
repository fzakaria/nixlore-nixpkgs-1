From: "blemouzy" <blemouzy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gscan2pdf : Build failed (perl5.38.2-gscan2pdf-2.13.3)
Date: Wed, 15 Oct 2025 14:46:59 +0000
Message-ID: <355168.c3406833867@nixpkgs.nixlore.dev>
In-Reply-To: <355168@nixpkgs.nixlore.dev>
References: <355168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355168#issuecomment-3406833867
X-GitHub-Login: blemouzy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have reproduced a similar error very recently. It's only just started happening, maybe it's something to do with CMake 4 in [#445447](https://github.com/NixOS/nixpkgs/issues/445447)?

Yes, same issue here:

```
error: builder for '/nix/store/i0i6cps28ri1wx7kai0qn6hlbr043k6x-perl5.40.0-gscan2pdf-2.13.4.drv' failed with exit code 2;
       last 25 log lines:
       > t/55_process_chain_w_delete2.t ................ ok
       > t/6_PageRange.t ............................... ok
       > t/75_Bboxtree.t ............................... ok
       > t/7_Canvas.t .................................. 1/36 WARNING: The convert command is deprecated in IMv7, use "magick" instead of "convert" or "magick convert"
       >
       > Gscan2pdf::Canvas::Bbox-Message: 14:46:09.319: deleted box brown at 214, 14
       > Gscan2pdf::Canvas::Bbox-Message: 14:46:09.346: deleted box quick at 92, 14
       > Gscan2pdf::Canvas::Bbox-Message: 14:46:09.347: deleted box The at 1, 14
       > Gscan2pdf::Canvas::Bbox-Message: 14:46:09.347: deleted box fox at 1, 80
       > Gscan2pdf::Canvas::Bbox-Message: 14:46:09.347: deleted box brown at 1, 159
       > t/7_Canvas.t .................................. ok
       > t/8_Config.t .................................. ok
       > t/90_MANIFEST.t ............................... skipped: Need the git repository to compare the MANIFEST.
       > t/91_critic.t ................................. skipped: Author test.  Set $ENV{TEST_AUTHOR} to a true value to run.
       > t/99_pod.t .................................... ok
       >
       > Test Summary Report
       > -------------------
       > t/241_threshold.t                           (Wstat: 256 (exited 1) Tests: 4 Failed: 1)
       >   Failed test:  4
       >   Non-zero exit status: 1
       > Files=244, Tests=1186, 323 wallclock secs ( 0.77 usr  0.28 sys + 142.45 cusr 76.86 csys = 220.36 CPU)
       > Result: FAIL
       > Failed 1/244 test programs. 1/1186 subtests failed.
       > make: *** [Makefile:940: test_dynamic] Error 255
       For full logs, run:
         nix log /nix/store/i0i6cps28ri1wx7kai0qn6hlbr043k6x-perl5.40.0-gscan2pdf-2.13.4.drv
error: 1 dependencies of derivation '/nix/store/y5x7wzsxjw7lvbigyza6chkr4kxcclb9-home-manager-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/53fvh742618q91z2hiyy41mf9l0pdjgk-home-manager-generation.drv' failed to build
```
