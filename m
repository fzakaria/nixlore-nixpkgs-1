From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/{assertions,warnings}: implement as tree-like attrs
Date: Thu, 03 Oct 2024 15:56:47 +0000
Message-ID: <342372.c2391775394@nixpkgs.nixlore.dev>
In-Reply-To: <342372@nixpkgs.nixlore.dev>
References: <342372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342372#issuecomment-2391775394
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, so I've had another go at it. Turns out that the message was evaluated in 3 places:

1. While being typechecked by the module system

This was expected, mitigated by adding the `lazy` option, which disables typechecking and preserves lazyness. This is not needed for `warnings`, because all legacy warnings already are behind a `mkIf` or similar. I've added a note recommending people not to enable it unless absolutely necessary, so we can typecheck as much as possible, as well as a warning stating that you should make sure to verify the message yourself if you do end up enabling it. I would count the `nixpkgs.config` assertion as a location where it's necessary.

All legacy options are `lazy` by default to ensure we don't break any out-of-tree modules.

2. During coercion while being hashed before being added to `assertions.legacy`

This is the most problematic part. We can't hash the message without evaling the message. Currently, I've switched to using the `lib.imap0 (i: ... "anon-${toString i}")` strategy, but the indices will shift everytime someone adds/removes an anonymous assertion and so you cannot disable an assertion in a stable manner. I'm tempted to make `assertions.legacy` into a list and handle it separately, but that might just add more convoluted coercion handling with little added value. We could also run through all legacy assertions, check if the user has disabled them and warn them that this is unstable?

I am also not sure how much I should strive to make this common with `warnings`. For `warnings`, there shouldn't be any problem with using the `hashString` approach, and it would make for a stable interface to let users disable legacy warnings. Is this property more important than similarity to legacy assertions?

3. While running the `collect'` before displaying warnings in `nixos/modules/system/activation/top-level.nix`

The `collect'` would further recurse into the attrset if the condition didn't trigger, and accidentally evaluate the `message`. I've made a custom version of `collect'` that has a stop condition when it finds something that looks like an assertion but is marked as `lazy`. The use for this function seems fairly niche, so I haven't added it to `lib.attrsets`, but I'd be happy to do so if someone asks. `warnings` still uses `lib.collect'`
