From: "jcaesar" <jcaesar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: generating completion/manual by running compiled program breaks cross compilation
Date: Wed, 10 Jul 2024 01:42:17 +0000
Message-ID: <308283.c2219312441@nixpkgs.nixlore.dev>
In-Reply-To: <308283@nixpkgs.nixlore.dev>
References: <308283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/308283#issuecomment-2219312441
X-GitHub-Login: jcaesar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Noticed this while working on #323161.

Looking around a bit,
```console
$ rg -lU 'installShellCompletion(?s).*<\(\$out/bin' | wc -l
329
```
is definitely more than the handful @SuperSandro2000 predicted [here](https://github.com/NixOS/nixpkgs/pull/289517#pullrequestreview-2092500881). (Looking at a small random sample, it seems most packages don't guard against this at all.)

One more "uuuh" I noticed is that so far, without the check, builds like `github:NixOS/nixpkgs/nixpkgs-24.05#pkgsCross.aarch64-multiplatform.qrtool` would succeed both on hosts with and without the [qemu-binfmt](https://search.nixos.org/options?channel=24.05&show=boot.binfmt.emulatedSystems&from=0&size=50&sort=relevance&type=packages&query=boot.binfmt.emulatedSystems) setup, but produce different results. Awkward. So disabling the check for cross compilation also isn't a good idea.
