From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgMusl.python311
Date: Sun, 02 Jun 2024 16:15:59 +0000
Message-ID: <315266.c2143920594@nixpkgs.nixlore.dev>
In-Reply-To: <315266@nixpkgs.nixlore.dev>
References: <315266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/315266#issuecomment-2143920594
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pkgsMusl.python311` is building at master.

You should test packages in isolation before reporting breakage.

Then, report breakage of the broken packages only.

From the log you reported, breakage seems to come from `python3.11-h2`:
> got build log for '/nix/store/qh7brwmhl404l5vv454i6zmz2gcps8cq-python3.11-h2-4.1.0.drv' from 'daemon'

Git clone nixpkgs and try to build the failing package specifically.

I have successfully built:

> nix build .#pkgsMusl.python311.pkgs.h2

In your logs there are indicators of a `flaky` test. Meaning, your host has not properly processed the tests in due time.

> FAILED test/test_flow_control_window.py:: TestAutomaticFlowControl::test_connection_only_empty - hypothesis.errors.Flaky: Hypothesis test_connection_only_empty

Re-build package to re-run tests.

Also, when testing for breakage, target `master`. `unstable` is already past.
Set `master` as input for nixpkgs, and update your lockfile:
> nix flake update

Considering your `shell.nix` other packages that you can build:
> numpy scipy sympy matplotlib jupyter ipython

(I believe some packages may fail. But it's just not the issue you reported.)

Also test newer versions of Python.

Regarding your project. That's not a good way to report problems. While I understand that is convenient to you, for us here at nixpkgs, it is vague and unproductive.
