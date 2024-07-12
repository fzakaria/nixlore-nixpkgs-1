From: "KoviRobi" <KoviRobi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: clamav
Date: Fri, 12 Jul 2024 10:36:37 +0000
Message-ID: <325510.c2225298706@nixpkgs.nixlore.dev>
In-Reply-To: <325510@nixpkgs.nixlore.dev>
References: <325510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325510#issuecomment-2225298706
X-GitHub-Login: KoviRobi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've done a bit of digging, it's failing with python3 unittest `_NO_TESTS_EXITCODE`.

I have run `nix develop nixpkgs#clamav`, `genericBuild`, and `checkPhase`, then started digging, in the build directory I saw `unit_tests/CTestTestfile.cmake` has the failing command
```
add_test(clamscan "/nix/store/z7xxy35k7620hs6fn6la5fg2lgklv72l-python3-3.12.4/bin/python3.12" "-m" "unittest" "--verbose" "clamscan")
```
and running that under `pdb`, I replaced `sys.exit` with a breakpoint and found it is doing `sys.exit(_NO_TESTS_EXITCODE)`.

So looks like `unittest` test discovery isn't picking up the files in https://github.com/Cisco-Talos/clamav/tree/main/unit_tests/clamscan.

Looking at https://github.com/Cisco-Talos/clamav/blob/main/CMakeLists.txt#L240 it seems like it first tries to use `pytest` then falls back on `unittest`, and indeed adding `pytest` to `checkInputs` seems to fix the failure.

Edit: `ctest` needs upper case `-V` flag for verbose, I was struggling to get verbose output because I used lower case `-v`.
