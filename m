From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: fix `hardeningEnable` with `__structuredAttrs = true;`
Date: Sat, 02 Nov 2024 17:51:19 +0000
Message-ID: <353131.c2453061585@nixpkgs.nixlore.dev>
In-Reply-To: <353131@nixpkgs.nixlore.dev>
References: <353131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353131#issuecomment-2453061585
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> One thing I think I've missed is the reason for exposing enabledHardeningOptions to the outside world. If we were going to do that we'd have to think hard about how it would interact with hardeningEnable and hardeningDisable in packages that also specify those - possibly adding some validation that detects contradictory combinations. If at all possible, I'd suggest not opening this can of worms at all.

AFAIU `mkDerivationArgument` isn't exposed at all?
This is only done because we need to evaluate the hardening settings before handing over to `makeDerivationArgument` which takes a validated `env` already (my understanding at least - the code there is kinda nasty to read IMHO).

Anyways, I think there's consensus to try a different approach.

I think that your suggestion with just concatenating `NIX_HARDENED_ENABLE` is reasonable now that we've agreed on going through staging anyways. I'll try that out to see if I missed a reason against that and push to #353142 then.
