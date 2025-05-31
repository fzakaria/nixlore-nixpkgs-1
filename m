From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] lib.modules: init types checkAndMerge to allow adding 'valueMeta'
Date: Sat, 31 May 2025 18:14:24 +0000
Message-ID: <391544.c2925529234@nixpkgs.nixlore.dev>
In-Reply-To: <391544@nixpkgs.nixlore.dev>
References: <391544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391544#issuecomment-2925529234
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * Figure out what we want to do with `addCheck`

This is critical. Currently any updates to `check` are ignored by the new code path, and that's not acceptable.
I think @infinisil's functor solution must be applied to `check` too, so that we can detect unexpected values there too.


> * Decide on status: _encouraged_, _internal_ ?

I think we need to know whether adoption for primitive types adversely affects performance and decide based on that whether this new interface is to be encouraged.



> * `type.{either, coercedTo}` we should migrate them in this PR ?

Yes, I think it's too risky to assume they'll be fine. They're part of validating the new interface.



> * should `headError` live under `valueMeta`,

The `headError` value is always evaluated, so it would cause the set of attribute names of `valueMeta` to be evaluated during normal operation. I think we should avoid that, at least for the primitive types, or as much as possible.
An alternative to much of the same effect is to have `headOk` as a bool outside of `valueMeta`, and have `valueMeta.error` with the same contract as `headError` currently has + `isNull headError == headOk`. Although that makes implementing a type harder to get right. Maybe the option code should just return `valueMeta = { valueMeta // { inherit headError; }; };`.



> * This is incredible helpful for automating error reports.

Sounds great! More thoughts:

Touches on the built-in assertions and warnings idea, which I believe should be built on top of `valueMeta`. Key lesson there was that we can't automatically know what to evaluate and when to evaluate it, so just making more info available is in line with that. Accessing that info is where the complexity comes in. I think you can make an application-specific assumption that all option values should be valid, or this could be controlled by the same/similar mechanism that declares when those builtin-assertions and warnings are relevant and need to be triggered.
Anyway, that's what I expect to happen after this.

(Also, regarding the previous point, evaluating `valueMeta` for this kind of feature should be absolutely fine, because that performance cost is insignificant for large-ish structures like submodules, and I don't expect much of a robustness problem in evaluating `attrNames valueMeta`.)
