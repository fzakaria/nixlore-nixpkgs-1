From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pytestCheckHook: support inclusion and exclusion of path globs, test items, keywords, and markers
Date: Sun, 23 Mar 2025 23:15:25 +0000
Message-ID: <386513.c2746540736@nixpkgs.nixlore.dev>
In-Reply-To: <386513@nixpkgs.nixlore.dev>
References: <386513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386513#issuecomment-2746540736
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cherry-picked the documentation changes onto nixos-unstable-small and the Nixpkgs Manual builds fine.

OfBorg's failures to build `nixpkgs-manual` on aarch64-linux seem to caused by a Perl plugin failing to pass three of its tests. That's not related to the issue.

Partial log:

```
error: builder for '/nix/store/bpl8lqqw67kpqd7jcqy0km6fn3rs67i9-perl5.40.0-XML-Parser-2.46.drv' failed with exit code 2;
       last 25 log lines:
       > PERL_DL_NONLAZY=1 "/nix/store/ds9x5fnzhspvcndr32i9qf5d95a3xd57-perl-5.40.0/bin/perl" "-MExtUtils::Command::MM" "-MTest::Harness" "-e" "undef *Test::Harness::Switches; test_harness(0, 'blib/lib', 'blib/arch')" t/*.t
       > t/astress.t ........... ok
       > t/cdata.t ............. ok
       > t/decl.t .............. ok
       > t/defaulted.t ......... ok
       > t/encoding.t .......... ok
       > t/external_ent.t ...... ok
       > t/file.t .............. ok
       > t/file_open_scalar.t .. ok
       > t/finish.t ............ ok
       > t/namespaces.t ........ ok
       > t/parament.t .......... ok
       > t/partial.t ........... Failed 1/3 subtests
       > t/skip.t .............. ok
       > t/stream.t ............ ok
       > t/styles.t ............ ok
       >
       > Test Summary Report
       > -------------------
       > t/partial.t         (Wstat: 0 Tests: 3 Failed: 1)
       >   Failed test:  3
       > Files=15, Tests=140,  2 wallclock secs ( 0.06 usr  0.03 sys +  0.73 cusr  0.49 csys =  1.31 CPU)
       > Result: FAIL
       > Failed 1/15 test programs. 1/140 subtests failed.
       > make: *** [Makefile:981: test_dynamic] Error 255
```

That is unrelated to this issue.

Given that `python3Packages.pytestCheckHook.tests` builds on aarch64-linux, and that the functionality is platform-agnostic, I'm going to merge this PR.
