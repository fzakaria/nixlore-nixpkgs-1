From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] versionCheckHook: Default `versionCheckProgram` to `mainProgram`
Date: Mon, 04 Aug 2025 02:02:40 +0000
Message-ID: <412768.c3148911057@nixpkgs.nixlore.dev>
In-Reply-To: <412768@nixpkgs.nixlore.dev>
References: <412768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412768#issuecomment-3148911057
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The fact that `lib.getExe` works as it does is not a problem. It's well documented and understood by it's consumers.

I personally think it’s surprising that we’d not be okay with `meta` causing a rebuild in the package it’s attached to, but okay with it causing rebuilds in potentially thousands of downstream packages. That seems like it eliminates the conceptual advantage of “metadata is just metadata, it doesn’t affect the ‘data plane’”, which I agree is a sensible property. So, insofar as we want to strongly enforce that property, I think that `lib.getExe` looking in `meta` *is* a problem.

At the same time, clearly a `mainProgram` declaration is both the correct thing to use both for `lib.getExe` and for things like `versionCheckHook`, and also useful for things that want to consume package metadata en masse. So I’m not sure how best to square this particular circle. The best idea I can come up with is to lift `mainProgram` to be a main derivation argument, make `lib.getExe` prefer `pkg.mainProgram` and `versionCheckHook` use `$mainProgram`, and then inherit it back into `meta` for compatibility and external consumers. What do you think of that plan?
