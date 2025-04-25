From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] incus-lts,lxc,lxcfs: 6.0.3 -> 6.0.4
Date: Fri, 25 Apr 2025 15:57:46 +0000
Message-ID: <396030.c2830810835@nixpkgs.nixlore.dev>
In-Reply-To: <396030@nixpkgs.nixlore.dev>
References: <396030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396030#issuecomment-2830810835
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay. I just cherry picked those commits. (And accidentally first ran the `nixosTests.incus.all` test. That ran btw. without problems for me.)

Then i did start the, apparently for the LTS version relevant, `nixosTests.incus-lts.all` test. That one didn't seem flaky to me but more actually broken.

It always fails here for me: https://github.com/NixOS/nixpkgs/blob/5630cf13cceac06cefe9fc607e8dfa8fb342dde3/nixos/tests/incus/incus-tests.nix#L304

When commenting out the following lines (so i basically disabled that part of the test) it ran to successfull completion:

https://github.com/NixOS/nixpkgs/blob/5630cf13cceac06cefe9fc607e8dfa8fb342dde3/nixos/tests/incus/incus-tests.nix#L302

https://github.com/NixOS/nixpkgs/blob/5630cf13cceac06cefe9fc607e8dfa8fb342dde3/nixos/tests/incus/incus-tests.nix#L306

Not sure hoewer yet why the `incus config set instances.lxcfs.per_instance=true` prevents the container from succesully starting.
