From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: fix `hardeningEnable` with `__structuredAttrs = true;`
Date: Sat, 02 Nov 2024 17:27:43 +0000
Message-ID: <353131.c2453055456@nixpkgs.nixlore.dev>
In-Reply-To: <353131@nixpkgs.nixlore.dev>
References: <353131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353131#issuecomment-2453055456
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Broadly seems sensible to me.

One thing I think I've missed is the reason for exposing `enabledHardeningOptions` to the outside world. If we were going to do that we'd have to think hard about how it would interact with `hardeningEnable` and `hardeningDisable` in packages that also specify those - possibly adding some validation that detects contradictory combinations. If at all possible, I'd suggest not opening this can of worms at all.

Also if we were going to allow caller-specified `enabledHardeningOptions`, I'd suggest renaming the `enabledHardeningOptions` declaration in the later `let` block to `enabledHardeningOptions'` to make it clear which is being referenced in any scope.

(or am I totally misinterpreting the impact of adding it to `makeDerivationArgument`?)
