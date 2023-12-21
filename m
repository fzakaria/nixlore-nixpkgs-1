From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] `lib.converge`: Deprecate
Date: Thu, 21 Dec 2023 18:20:52 +0000
Message-ID: <275760.c1866742463@nixpkgs.nixlore.dev>
In-Reply-To: <275760@nixpkgs.nixlore.dev>
References: <275760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275760#issuecomment-1866742463
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The function is not obsolete - just bad.

All instances of this function being used in Nixpkgs have a better solution. So the function is not just bad by itself, it also leads to poor code being written with it. And this extends to third-party code: In a quick search I couldn't find any good uses for it. I think that's very good grounds for deprecating a function..

And, in the off chance that it _did_ actually have a good use case, we can still bring it back, or find a better replacement, but then with an _actual_ use case. And that's what I'm doing with `filterAttrsRecursiveBottomUp`.

Really, `converge` should never have been added, and indeed, the original reason for it being added (see https://github.com/nixos/nixpkgs/commit/67b1265fb3d38ead5a57fee838405a2d997777c2) is being addressed in this PR by using `builtins.genericClosure` instead.
