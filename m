From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/modules: add `definedOptionsOnly` option to `evalModules`
Date: Fri, 27 Jun 2025 16:09:00 +0000
Message-ID: <333799.c3013570709@nixpkgs.nixlore.dev>
In-Reply-To: <333799@nixpkgs.nixlore.dev>
References: <333799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333799#issuecomment-3013570709
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just another two cents is we need to be wary of anything that behaves like `filterAttrs`, because it invariably leads to infinite recursions when the result is accessed recursively through a fixed point (such as the module system `config`, `options.foo.value`, or the humble `lib.fix`'s callback argument). If you're "lucky" the attribute names don't actually involve recursion; only your attribute values do, but that only gives you a false sense of security. Neither `mkIf` nor `optionalAttrs` conditions can refer to the fixpoint.

The `format.generate` example combines the best of both worlds by delaying the filtering until the very last moment, so that it doesn't affect the fixpoint.

Final thoughts:
- `submodule` and `record` serve different use cases, motivated by simplicity and the distinction between use cases that need fixpoints and ones that don't (but you've probably read something like that)
- https://github.com/NixOS/nixpkgs/pull/391544 adds extra return channels besides the option value. This could be a pathway to yet another solution where the option value (aka `config`) is optimized for programming, while a filtered variation can be accessed easily through `valueMeta`. Maybe. I haven't thought much about this yet.
