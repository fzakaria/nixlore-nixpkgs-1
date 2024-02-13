From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.qcodes: fix src, wheel version
Date: Tue, 13 Feb 2024 23:07:10 +0000
Message-ID: <288404.c1942790290@nixpkgs.nixlore.dev>
In-Reply-To: <288404@nixpkgs.nixlore.dev>
References: <288404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288404#issuecomment-1942790290
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I know how to disable tests; you don't have to quote the manual at me. My point was, if you saw the linked issues, I have no way of knowing which tests are relevant, as (outside of the error) I see no common thread between them.

I'm not sure we're on the same page here so let's reset. So far ofborg has failed twice in the unit tests for x64 linux while they build locally, the failing tests are:
- https://logs.ofborg.org/?attempt_id=237e6cca-42be-4a1a-98f1-21529787f4eb&key=nixos%2Fnixpkgs.288404
```console
FAILED tests/parameter/test_parameter_ramp.py::test_step_ramp 
```
and then the second time ofborg tried to build a different test fails.
- https://logs.ofborg.org/?key=nixos/nixpkgs.288404&attempt_id=cd0196c7-ff57-4511-b313-45ca7452ec9d
```console
FAILED tests/test_monitor.py::test_setup_teardown - RuntimeError: Failed to start server
FAILED tests/test_monitor.py::test_monitor_replace - RuntimeError: Failed to start server
FAILED tests/test_monitor.py::test_double_join - RuntimeError: Failed to start server
ERROR tests/test_monitor.py::test_connection - RuntimeError: Failed to start server
ERROR tests/test_monitor.py::test_instrument_update - RuntimeError: Failed to start server
ERROR tests/test_monitor.py::test_monitor_root_instr[True] - RuntimeError: Failed to start server
ERROR tests/test_monitor.py::test_monitor_root_instr[False] - RuntimeError: Failed to start server
```

neither of the issues you linked mentioned the above test failures and to me appear to be different failures and do not seem relevant to the failures reported by ofborg.

what i was suggesting was creating an issue(s) upstream with the errors from the tests and then disable them: eg:

```nix
  disabledTestPaths = [
    [...]
    # link to created upstream issue 
    "tests/test_monitor.py"
  ];

  disabledTests = [
    [...]
    # link to created upstream issue
    "test_step_ramp"
  ];
```

which seems to be pretty standard for python packages -- eg, disabling flaky tests, which is why i linked in the manual.

> IMO It's a waste of time to try disabling them one-by-one - either we disable tests entirely or we find a different approach. If you have an idea for the latter I'm open to it, else I might just go with the former.

eh, disabling them one by one and reporting them upstream is really the only way they get fixed and we get reliable builds. however, given the scope of the brokenness -- so far both x64 linux builds failed in different ways -- this is drifting farther outside of the scope of this PR and I think there is an argument to be made that it is fine to merge these changes as is.
