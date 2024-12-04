From: "Rhys-T" <Rhys-T@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: fpc-3.2.2 - darwin, but only in CI?
Date: Wed, 04 Dec 2024 21:46:48 +0000
Message-ID: <358328.c2518626778@nixpkgs.nixlore.dev>
In-Reply-To: <358328@nixpkgs.nixlore.dev>
References: <358328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358328#issuecomment-2518626778
X-GitHub-Login: Rhys-T
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One other, unrelated thing on `fpc` that I happened to notice while trying to track this down. This doesn't seem to actually affect anything, so it may not be worth fixing and causing a bunch of rebuilds, but the `fpc` derivation currently builds everything in `installPhase` rather than `buildPhase`. Apparently [its Makefile has the default target set to just print out a list of targets](https://gitlab.com/freepascal.org/fpc/source/-/blob/main/Makefile?ref_type=heads#L4) rather than actually build anything. Adding `buildFlags = ["build"];` (or `["all"]`) should fix that, but again, I don't know if it's worth it.
