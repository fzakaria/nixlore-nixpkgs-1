From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] clamav: fix tests on sandboxed Darwin
Date: Fri, 27 Jun 2025 15:16:03 +0000
Message-ID: <419567.c3013428645@nixpkgs.nixlore.dev>
In-Reply-To: <419567@nixpkgs.nixlore.dev>
References: <419567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419567#issuecomment-3013428645
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 419567`
Commit: `e014371c40390d55f557d682bb9eed7d04279492`

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- clamav
- clamtk
- clamtk.man

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- clamav
- clamtk
- clamtk.man

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- clamav

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- clamav

---

Error logs: `aarch64-darwin`

clamav
<pre>========================= 1 failed, 12 passed in 8.92s =========================

    Start 6: sigtool
5/6 Test #6: sigtool ..........................   Passed    1.01 sec
6/6 Test #5: freshclam ........................   Passed   42.05 sec

83% tests passed, 1 tests failed out of 6

Total Test time (real) =  57.41 sec

The following tests FAILED:
	  4 - clamd (Failed)
Errors while running CTest
make[3]: *** [CMakeFiles/check.dir/build.make:70: CMakeFiles/check] Error 8
make[3]: Leaving directory '/private/tmp/nix-build-clamav-1.4.3.drv-0/clamav-1.4.3/build'
make[2]: *** [CMakeFiles/Makefile2:1312: CMakeFiles/check.dir/all] Error 2
make[2]: Leaving directory '/private/tmp/nix-build-clamav-1.4.3.drv-0/clamav-1.4.3/build'
make[1]: *** [CMakeFiles/Makefile2:1319: CMakeFiles/check.dir/rule] Error 2
make[1]: Leaving directory '/private/tmp/nix-build-clamav-1.4.3.drv-0/clamav-1.4.3/build'
make: *** [Makefile:563: check] Error 2</pre>

---

Since this PR is supposed to "fix the tests on sandboxed Darwin", I suppose this is a blocker.
