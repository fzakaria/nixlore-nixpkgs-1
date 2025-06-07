From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci/eval/compare/get-nixos-module-maintainers.nix: init
Date: Sat, 07 Jun 2025 18:12:17 +0000
Message-ID: <413097.c2952834414@nixpkgs.nixlore.dev>
In-Reply-To: <413097@nixpkgs.nixlore.dev>
References: <413097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413097#issuecomment-2952834414
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't understand however why you consider scripts in `ci/` illegal.

Well `ci/` should contain things used by CI. I don't see a script in this form being used by CI, neither in here (obviously), nor in the future - because the best way to do this for CI, would be to integrate it into `maintainers.nix`.

(Another reason is error-handling - throwing an error on some files is not going to work for CI)

> Making a script was the initial goal. It becoming both upstreamable and also a proper nix function and not a shell script is a happy accident.

This very much sounds like `maintainers/scripts/` is the right place. Sorry again for the bad advice of moving it, then. I'd just pick the relevant code from it, in case I'll want to work on this.

> Inlining this file in its current form into `ci/eval/compare/maintainers.nix` serves IMO no other purpose than to make the file tree in `ci/` look slightly slimmer at the expense of ergonomics.

Eh, no. Integrating this file into `maintainers.nix` would result in CI actually pinging module maintainers and requesting their review.
