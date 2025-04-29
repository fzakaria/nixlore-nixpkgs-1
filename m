From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.sentry-sdk_2: disable more flaky tests
Date: Tue, 29 Apr 2025 00:51:26 +0000
Message-ID: <399947.c2837141693@nixpkgs.nixlore.dev>
In-Reply-To: <399947@nixpkgs.nixlore.dev>
References: <399947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399947#issuecomment-2837141693
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`sentry-sdk` fails with `test_stacktrace_big_recursion` for me:
```
[gw9] darwin -- Python 3.12.9 /nix/store/xzjghvsg4fhr2vv6h4scihsdrgk4i76w-python3-3.12.9/bin/python3.12
sentry_init = <function sentry_init.<locals>.inner at 0x103f0b920>
capture_events = <function capture_events.<locals>.inner at 0x103f0b9c0>

    @pytest.mark.skipif(
        sys.version_info < (3, 11),
        reason="this test appears to cause a segfault on Python < 3.11",
    )
    def test_stacktrace_big_recursion(sentry_init, capture_events):
        """
        Ensure that if the recursion limit is increased, the full stacktrace is not captured,
        as it would take too long to process the entire stack trace.
        Also, ensure that the capturing does not take too long.
        """
        sentry_init()
        events = capture_events()
    
        def recurse():
            recurse()
    
        old_recursion_limit = sys.getrecursionlimit()
    
        try:
            sys.setrecursionlimit(100_000)
            recurse()
        except RecursionError as e:
            capture_start_time = time.perf_counter_ns()
            sentry_sdk.capture_exception(e)
            capture_end_time = time.perf_counter_ns()
        finally:
            sys.setrecursionlimit(old_recursion_limit)
    
        (event,) = events
    
        assert event["exception"]["values"][0]["stacktrace"] is None
        assert event["_meta"] == {
            "exception": {
                "values": {"0": {"stacktrace": {"": {"rem": [["!config", "x"]]}}}}
            }
        }
    
        # On my machine, it takes about 100-200ms to capture the exception,
        # so this limit should be generous enough.
>       assert (
            capture_end_time - capture_start_time < 10**9
        ), "stacktrace capture took too long, check that frame limit is set correctly"
E       AssertionError: stacktrace capture took too long, check that frame limit is set correctly
E       assert (1248348621468125 - 1248347382253375) < (10 ** 9)
```
