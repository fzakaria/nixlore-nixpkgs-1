From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bashunit: 0.19.1 -> 0.20.0
Date: Mon, 09 Jun 2025 15:30:21 +0000
Message-ID: <415287.c2956141815@nixpkgs.nixlore.dev>
In-Reply-To: <415287@nixpkgs.nixlore.dev>
References: <415287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415287#issuecomment-2956141815
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some tests fail on darwin: 

 There were 3 failures:
       >
       > |1) tests/acceptance/parallel_spy_parallel_test.sh
       >  Tests:      0 totalAssertions: 0 total No tests found Time taken: 239 ms✗ Failed: Spies work in parallel    Expected '1'    to be exactly '0'
       > |2) tests/unit/clock_test.sh
       > |✗ Failed: Now on osx without perl
       > |    Expected '1727708708326957000'
       > |    but got  '1727708708326957056'
       > |3) tests/unit/console_results_test.sh
       > |✗ Failed: Render execution time on osx with perl
       > |    Expected 'Tests:      186 passed, 7 skipped, 7 incomplete, 2 snapshot, 2 failed, 204 total
       > |Assertions: 0 passed, 0 skipped, 0 incomplete, 0 snapshot, 0 failed, 0 total
       > |
       > | Some tests failed
       > |Time taken: -0 ms'
       > |    to match 'Time taken: [[:digit:]]+(\.[[:digit:]]+)? ms'
       >
       > Tests:      342 passed, 7 skipped, 7 incomplete, 2 snapshot, 3 failed, 361 total
       > Assertions: 476 passed, 7 skipped, 8 incomplete, 2 snapshot, 3 failed, 496 total
       
I cannot reproduce the test failures 2 and 3 upstream and thus I suspect they are related to some darwin sandbox issue. For failure 1 I opened https://github.com/TypedDevs/bashunit/issues/433 upstream.
