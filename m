From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci: run shellcheck and shfmt on shell scripts
Date: Sun, 10 Nov 2024 17:04:25 +0000
Message-ID: <353490.c2466810577@nixpkgs.nixlore.dev>
In-Reply-To: <353490@nixpkgs.nixlore.dev>
References: <353490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353490#issuecomment-2466810577
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I agree that standardizing on `.bash` makes sense.

I'd say:
- All shell scripts referenced via nix use `.bash` (there are no other shells used inside nixpkgs, right?)
- All stand-alone scripts remove the extension. Essentially all those with `+x`. Not sure whether there are more than `maintainers/scripts/...` and some in `ci/...`.
- Thus, no `.sh` should remain - we could even add a simple ci check for that.

I think we should apply the no-extension-for-executables to all scripts (perl, python, ...) in maintainers, too. Everything that is executable, should "identify" via shebang anyway.
