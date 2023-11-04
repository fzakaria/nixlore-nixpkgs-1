From: "6t8k" <6t8k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geany: 1.38 -> 2.0
Date: Sat, 04 Nov 2023 21:32:58 +0000
Message-ID: <265362.c1793560082@nixpkgs.nixlore.dev>
In-Reply-To: <265362@nixpkgs.nixlore.dev>
References: <265362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265362#issuecomment-1793560082
X-GitHub-Login: 6t8k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**geany, geany.passthru.tests on x86_64-darwin — Success**
```
../build-aux/test-driver: line 112: 55870 Trace/BPT trap: 5       "$@" >> "$log_file" 2>&1
XFAIL: test_sidebar
============================================================================
Testsuite summary for Geany 2.0
============================================================================
# TOTAL: 2
# PASS:  1
# SKIP:  0
# XFAIL: 1
# FAIL:  0
# XPASS: 0
# ERROR: 0
============================================================================
<snip>
checkPhase completed in 1 minutes 28 seconds
```
**geany, geany.passthru.tests on x86_64-linux — Success**
```
PASS: test_utils
PASS: test_sidebar
============================================================================
Testsuite summary for Geany 2.0
============================================================================
# TOTAL: 2
# PASS:  2
# SKIP:  0
# XFAIL: 0
# FAIL:  0
# XPASS: 0
# ERROR: 0
============================================================================
```
Looks like it's[^1] working as intended. :)

Local Darwin builds would fail by default and have a confusing test result (`test_sidebar` listed as `XPASS` with the suite failing), but maybe that could be acceptable for the time being. The other option would be to skip the test on Darwin. I couldn't find out so far how to skip tests via Automake facilities, so lacking an alternative the only option I see would be applying a patch. The test would be completely gone from the logs, but the derivation would be locally reproducible in that case.

Will squash and mark this PR ready for review once ofborg has finished.

Edit: for clarity, before these 2, there are 351 other tests that ran successfully from the start on both Linux and Darwin.

[^1]: https://www.gnu.org/software/automake/manual/automake.html#index-XFAIL_005fTESTS
