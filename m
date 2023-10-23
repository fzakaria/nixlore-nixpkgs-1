From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/test-driver: provide a global timeout
Date: Mon, 23 Oct 2023 00:23:07 +0000
Message-ID: <262839.c1774247381@nixpkgs.nixlore.dev>
In-Reply-To: <262839@nixpkgs.nixlore.dev>
References: <262839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262839#issuecomment-1774247381
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:+1: this is more robust than `meta.timeout`, e.g. when tests are accumulated with `symlinkJoin` or some reporting derivation.
Would love to use this in Nix itself to report which tests have run in which test environments. That's currently far too opaque.

> TODO: self tests?

You could write a test with a short timeout and a long sleep somewhere, then transform it with [`testers.testBuildFailure`](https://nixos.org/manual/nixpkgs/unstable/#tester-testBuildFailure), which produces a log in its `$out`.
You can then grep the log from a `runCommand` to make sure it failed in the right way (ie not due to an unrelated error).
