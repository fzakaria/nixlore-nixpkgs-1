From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Nixos tests build discrepancy
Date: Wed, 27 Mar 2024 18:06:45 +0000
Message-ID: <276816.c2023457265@nixpkgs.nixlore.dev>
In-Reply-To: <276816@nixpkgs.nixlore.dev>
References: <276816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276816#issuecomment-2023457265
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My apologies I was not aware tests were invoked with how you described.

To be fair, there are several ways of invoking those tests. Sorry if my reply sounded harsh, that was not my intention btw!

> If you have an enumeration of tests that are broken, complete or not, it would be nice to have the list for a future change.

So, unfortunately a few tests don't work with `nix-build` already, but basically anything using returning an invocation of `make-test-python.nix` should be affected.

Regarding `kernel-generic.nix`: what I usually do is enumerating the kernels that have changed in the PR I'm currently reviewing. I.e. if 6.1 and 6.6 got updated, I do `nix-build nixos/tests/kernel-generic.nix -A linux_6_{1,6}`.

That said, didn't the issue happen because a few tests were invoking the function from `make-test-python` with `{}` (which you also fixed in here)? AFAIU that's the only case where this function is invoked w/o `system` being passed down.

Also, just as a general recommendation, I'd suggest to not use the flake-style interface here: as long as we don't have lazy trees, this means that on each change, a new nixpkgs will be copied to your store when invoking `nix build`. That doesn't invalidate the issue you've had of course and it's still worth fixing, but for active development on nixpkgs using the non-flake variant is probably more developer friendly currently.
