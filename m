From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: fix eval of tests
Date: Tue, 25 Mar 2025 14:43:57 +0000
Message-ID: <393063.c2751507127@nixpkgs.nixlore.dev>
In-Reply-To: <393063@nixpkgs.nixlore.dev>
References: <393063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393063#issuecomment-2751507127
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breakage seems unfortunate.

From a language perspective:

An attributeSet with `__functor` is polymorphic. So `builtins.isFunction` should return `true` because it is a function
`builtins.isAttrs`  should also return `true` (since it is polymorphic).

I expect this regression where introduced by: https://github.com/NixOS/nixpkgs/pull/386208

Previously it returned a lambda function now returns a functor, both of which are arguably `functions`.

@roberth Should we revert #386208 ? 

Revert no:

- So far seems the only breakage ?
- A value produced by `with lib.types; either function str` should be checked with `lib` arguably. We can't expect builtins to know about what lib.types returns.
- This might be an arguably small regression which might be ok, if we add it to the lib breaking release notes?

Revert yes:
- lib must guarantee stability and could cause more breakage if people don't expect their options value to get tranformed into a _functor by .merge
