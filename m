From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.qcodes: fix src, wheel version
Date: Tue, 13 Feb 2024 23:32:31 +0000
Message-ID: <288404.c1942852262@nixpkgs.nixlore.dev>
In-Reply-To: <288404@nixpkgs.nixlore.dev>
References: <288404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288404#issuecomment-1942852262
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The way they've designed some of their tests is sloppy and questionable.
It seems that they are checking the _count_ of log messages and asserting on that.

The actual error for the [first borgo failure](https://logs.ofborg.org/?attempt_id=237e6cca-42be-4a1a-98f1-21529787f4eb&key=nixos%2Fnixpkgs.288404) was
```
E           assert 2 == 1
E            +  where 2 = len([<LogRecord: qcodes.instrument.visa, 20, /nix/store/mvn3797a834h2cyyhbh6izzsw3qbgn2n-python3.11-qcodes-0.44.1/lib/python3.11/site-packages/qcodes/instrument/visa.py, 30, "Closing VISA handle to %s as there are no non weak references to the instrument.">, <LogRecord: qcodes.parameters.parameter_base, 30, /nix/store/mvn3797a834h2cyyhbh6izzsw3qbgn2n-python3.11-qcodes-0.44.1/lib/python3.11/site-packages/qcodes/parameters/parameter_base.py, 765, "cannot sweep test_step from 40 to 'A' - jumping.">])
E            +    where [<LogRecord: qcodes.instrument.visa, 20, /nix/store/mvn3797a834h2cyyhbh6izzsw3qbgn2n-python3.11-qcodes-0.44.1/lib/python3.11/site-packages/qcodes/instrument/visa.py, 30, "Closing VISA handle to %s as there are no non weak references to the instrument.">, <LogRecord: qcodes.parameters.parameter_base, 30, /nix/store/mvn3797a834h2cyyhbh6izzsw3qbgn2n-python3.11-qcodes-0.44.1/lib/python3.11/site-packages/qcodes/parameters/parameter_base.py, 765, "cannot sweep test_step from 40 to 'A' - jumping.">] = <_pytest.logging.LogCaptureFixture object at 0x7ffde6676e90>.records
```
i.e., the test code expects only one log message, but sees two.

This `Closing VISA handle` message is unexpected from the point of view of the test code, as it's a resource management leak (at least, according to a guess from someone on the first linked upstream issue).

The issues I linked above are similar in that they have the same message about `Closing VISA handle` for presumably the same reason. In the second linked issue's case, the assertion was testing for the content of the message, so they "fixed" the test by checking if the expected message was present anywhere in the logs, instead of testing for absolute equality.

However, these other length-based tests are still going to be flaky, especially if there are race conditions (or whatever other causes) for freeing resources.

Looking into [the second borgo failure](https://logs.ofborg.org/?key=nixos/nixpkgs.288404&attempt_id=cd0196c7-ff57-4511-b313-45ca7452ec9d), it also seems to be some resource management issue:
```
  OSError: [Errno 98] error while attempting to bind on address ('127.0.0.1', 59148): address already in use
```
I'm not a python programmer and know nothing about qcodes, so I don't have a way of reliably identifying which tests are susceptible to resource management issues - which is why for me, I don't think disabling tests one-by-one in this case is going to necessarily solve anything, especially if borgo or hydra chokes later on and I have no way to predict that.

Please note that there are over 2400 tests, and none of the test failures are locally reproducible, which is why I consider trial-and-error to be a waste of time.

I'd also make the point that neither of the changes in this PR would affect the tests' flakiness, so as-is, the PR is leaving the package in a strictly better position than before. Though I'm happy to disable all tests outright if that's what we're going with.
