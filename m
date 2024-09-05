From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos: switch to `switch-to-configuration-ng` by default
Date: Thu, 05 Sep 2024 08:17:14 +0000
Message-ID: <339727.c2330897734@nixpkgs.nixlore.dev>
In-Reply-To: <339727@nixpkgs.nixlore.dev>
References: <339727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339727#issuecomment-2330897734
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> To make sure that all the tests still pass, we could (ab)use the python-test-refactoring hydra jobset.

We discussed this on Matrix and the conclusion was:

1. The `switchTest{,Ng}` test is already pretty comprehensive.
2. If this blocks the channel then we revert.
3. If all the channel blockers pass then any failure in the remaining non‐blocking tests probably isn’t catastrophic (otherwise it ought to be a channel blocker).
4. In the worst case of 3, we roll back and things outside the happy path are broken for a few days; pretty standard for NixOS.

I don’t have any objection to doing a Hydra jobset, but I also personally think that it’s probably not necessary. This rewrite is pretty well‐scoped and well‐tested and the channel‐blocking tests are there as a stopgap. I expect most likely nothing to break from this, as opposed to something like the upcoming systemd stage 1 change, which I would be shocked if it didn’t break *someone’s* configuration, so I personally consider this change low on the cowboy scale given the amount of care that has gone into the new implementation and its opt‐in availability.

> Won't this change break `nixos-rebuild` for current users of `switch-to-configuration-ng`?

No. The old behaviour is:

* nothing set: Perl program
* `enable = false`: no program
* `enable = true`: Perl program
* `enableNg = false`: Perl program
* `enableNg = true`: error
* `enable = false` and `enableNg = false`: no program
* `enable = false` and `enableNg = true`: Rust program
* `enable = true` and `enableNg = true`: error
* `enable = true` and `enableNg = false`: Perl program

We make it so that the two options don’t conflict; instead, `enableNg` takes priority if both are set, and defaults to `enable`. With changes in bold, the new behaviour is:

* nothing set: **Rust program**
* `enable = false`: no program
* `enable = true`: **Rust program**
* `enableNg = false`: Perl program
* `enableNg = true`: **Rust program**
* `enable = false` and `enableNg = false`: no program
* `enable = false` and `enableNg = true`: Rust program
* `enable = true` and `enableNg = true`: **Rust program**
* `enable = true` and `enableNg = false`: Perl program

So this should maintain compatibility with every previous configuration, except that the default choice has changed. If you can think of a better way to describe this in the commit message I can try to amend it, but it’s a little subtle.
