From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/{assertions,warnings}: implement as tree-like attrs
Date: Sun, 22 Sep 2024 21:18:42 +0000
Message-ID: <342372.c2366968789@nixpkgs.nixlore.dev>
In-Reply-To: <342372@nixpkgs.nixlore.dev>
References: <342372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342372#issuecomment-2366968789
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see that you're trying to do a good job with thorough checking, which as a fan of good DX and static checking, I can very much relate to. However, the module system is very different from most other languages or configuration systems, by virtue of its fairly unique architecture, doing runtime checks in a lazy language. This has profound implications for the implementation trade-offs.

The module system is very sensitive when it comes to the specifics of its behavior, especially regarding strictness (laziness). It is very important for it to be as lazy as possible, so that it avoids running into errors that shouldn't be triggered, or infinite recursions.

We also need to care for users who write their own modules with `assertions` and `warnings`. By forcing them to migrate their code immediately, you put them in a position where they have to choose whether to support NixOS stable or unstable. This isn't great for end users, but particularly problematic for maintainers who need their module to work on both releases. For this reason, we can't accept an immediate breaking change in the `assertions`/`warnings` type. However, this can be resolved by translating list-based definitions to attributes like `"anon-${i}"`.
For this you need something like `coercedTo` but using `imap` instead of `map` in the `merge` function.


> * Rewrite the assertion message or somehow should rewrite `nixosExpectedSystem` to not refer to `nixpkgs.system` (not sure where to start, or whether this even inherently makes sense)

As said, we must not regress in laziness, so this should be solved in the module system; not the code that uses the module system.

>  * Add a `lazy` bool option to `assertion`/`warning` to allow for disabling type checking/eval of `message`

Lazy and unchecked are fast. The module system will check the message because it's a submodule anyway; just later than you envisaged. This will make it run a bit faster, and a bit more reliably.
Ideally infrequently used values, like the message, are checked in a static way, such as with a test. Anything that's important is worth testing.

>  * Disable this part of the eval test or somehow modify it to set `nixpkgs.system` so it doesn't throw (however, I'm not sure what implications this has, but it doesn't seem very desirable).

That module already needs to balance complicated compatibility and error reporting at the cost of basically no simplicity and very little room to spare in terms of making literally anything more strict. I would be happy to review or discuss changes that improve the end user experience of that module, which I believe is still possible, but I feel like this may be the wrong reason.
I don't know if you've studied it in detail; if not, it's probably best to that module untouched and solve the problem in the module system itself.

I hope my earlier [suggestion](https://github.com/NixOS/nixpkgs/pull/342372/files#r1770633150) helps to make it work again.
