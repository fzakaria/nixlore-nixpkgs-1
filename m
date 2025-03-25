From: "acuteaangle" <acuteaangle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qr-backup: init at 1.1.4
Date: Tue, 25 Mar 2025 22:54:07 +0000
Message-ID: <392426.c2752721319@nixpkgs.nixlore.dev>
In-Reply-To: <392426@nixpkgs.nixlore.dev>
References: <392426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392426#issuecomment-2752721319
X-GitHub-Login: acuteaangle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> To be honest, I've never quite understood the idea that tests should run on every machine that installs something, rather than only for developers or as a troubleshooting step.

Running tests on _install_ is fairly uncommon in NixOS, but running tests _after building from source_ is preferred.
Being a standalone Python script blurs those lines a bit.

I don’t believe the tests would run when a typical user installs the package, assuming they haven’t configured their system to build everything from source.
The tests would only run on the system that actually builds the package (fetch the source, apply any Nix-specific patches, move things to the correct directories).

It would be trivial to not run the tests, but it makes it a lot easier to approve package updates for Nixpkgs if there was testing in CI on the Nicole’s side as well.
(There is a bot which can automatically create an update PR and ping package maintainers after an upstream release; having CI on that (and being able to make use of the tests locally on NixOS) makes it way easier to catch NixOS-specific issues in cases you might not try manually.)

> [There is a guide I wrote newly as of yesterday](https://github.com/za3k/qr-backup/blob/master/tests/test.py#L20) which I believe should be printing in the output of the tests, explaining how to debug exactly this problem. If it's not, I'm confused why not.

That guide did print; I cut it for brevity; it is very useful and I followed it until realizing the regression tests are far too fragile for Nixpkgs—however, once I stopped focusing on getting it working, I realized they’re not actually useful or necessary here.

The regression tests are only useful upstream; they say very little about the correctness of the Nix package.
I think it makes the most sense to disable the regression tests on the Nix side, and only keep the roundtrip tests (as checking that the program still runs and produces sensible output on Nix after an update _is_ important)

The two failing `--encrypt*` tests _do_ seem to be a real problem in the current revision of the Nix package; I’ll need to figure out why that’s happening.
