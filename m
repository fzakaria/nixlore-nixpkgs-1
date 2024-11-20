From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: apacheHttpdPackages.mod_tile
Date: Wed, 20 Nov 2024 07:38:06 +0000
Message-ID: <357489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357489
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. Build `apacheHttpdPackages.mod_tile` on an unstable channel or master
2. See failure at `checkPhase`

## Build log

Build Log
Too long for GitHub. Relevant part below, full log available [on Hydra](https://cache.nixos.org/log/dcrh75klcb3fy31kfbkrcxvzqjx6jqg5-mod_tile-0.7.1.drv)
```
[100%] Built target gen_tile_test
buildPhase completed in 1 minutes 36 seconds
Running phase: checkPhase
check flags: SHELL=/nix/store/0irlcqx2n3qm6b1pc9rsd2i8qpvcccaj-bash-5.2p37/bin/bash VERBOSE=y test
Running tests...
/nix/store/4kb60dy0dg80ww8gh2av4by4vwn8l48k-cmake-3.30.5/bin/ctest --force-new-ctest-process 
Test project /build/source/build
      Start  1: gen_tile_test
 1/25 Test  #1: gen_tile_test ....................   Passed    7.62 sec
      Start  2: create_dirs
 2/25 Test  #2: create_dirs ......................   Passed    0.01 sec
      Start  3: start_renderd
 3/25 Test  #3: start_renderd ....................   Passed    0.01 sec
      Start  4: start_httpd
 4/25 Test  #4: start_httpd ......................   Passed    0.16 sec
      Start  5: render_speedtest
 5/25 Test  #5: render_speedtest .................   Passed   11.81 sec
      Start  6: render_expired
 6/25 Test  #6: render_expired ...................***Timeout  60.06 sec
Rendering client

      Start  7: render_list
 7/25 Test  #7: render_list ......................***Timeout  60.07 sec
Rendering client

      Start  8: render_old
 8/25 Test  #8: render_old .......................***Timeout  60.06 sec
Rendering old tiles

      Start  9: download_tile_jpg
 9/25 Test  #9: download_tile_jpg ................   Passed    1.12 sec
      Start 10: status_and_dirty_jpg
10/25 Test #10: status_and_dirty_jpg .............   Passed    1.11 sec
      Start 12: download_tile_png256
11/25 Test #12: download_tile_png256 .............   Passed    1.07 sec
      Start 15: download_tile_png32
12/25 Test #15: download_tile_png32 ..............   Passed    1.07 sec
      Start 18: download_tile_webp
13/25 Test #18: download_tile_webp ...............   Passed    1.06 sec
      Start 21: check_tiles
14/25 Test #21: check_tiles ......................   Passed    0.08 sec
      Start 22: stats_urls
15/25 Test #22: stats_urls .......................   Passed    0.09 sec
      Start 11: remove_tile_jpg
16/25 Test #11: remove_tile_jpg ..................   Passed    0.00 sec
      Start 13: status_and_dirty_png256
17/25 Test #13: status_and_dirty_png256 ..........   Passed    2.12 sec
      Start 14: remove_tile_png256
18/25 Test #14: remove_tile_png256 ...............   Passed    0.00 sec
      Start 16: status_and_dirty_png32
19/25 Test #16: status_and_dirty_png32 ...........   Passed    2.13 sec
      Start 17: remove_tile_png32
20/25 Test #17: remove_tile_png32 ................   Passed    0.00 sec
      Start 19: status_and_dirty_webp
21/25 Test #19: status_and_dirty_webp ............   Passed    2.12 sec
      Start 20: remove_tile_webp
22/25 Test #20: remove_tile_webp .................   Passed    0.00 sec
      Start 23: stop_renderd
23/25 Test #23: stop_renderd .....................   Passed    0.04 sec
      Start 24: stop_httpd
24/25 Test #24: stop_httpd .......................   Passed    0.01 sec
      Start 25: clear_dirs
25/25 Test #25: clear_dirs .......................   Passed    0.02 sec

88% tests passed, 3 tests failed out of 25

Total Test time (real) = 211.91 sec

The following tests FAILED:
          6 - render_expired (Timeout)
          7 - render_list (Timeout)
          8 - render_old (Timeout)
Errors while running CTest
make: *** [Makefile:71: test] Error 8
```
## Additional context

It looks like tests are failing.

Upstream has released a newer version than we have, maybe that fixed it? https://github.com/openstreetmap/mod_tile/releases/tag/v0.7.2

## Metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 5.15.163, NixOS, 24.11 (Vicuna), 24.11.20240723.2874fc4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - nixpkgs: `/home/tomodachi94/nixpkgs`

## Notify maintainers

@jglukasik (no activity on their Nixpkgs fork in 6 years)

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/357489
