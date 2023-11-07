From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] `lib.fileset.maybeMissing`: init
Date: Tue, 07 Nov 2023 16:51:18 +0000
Message-ID: <265964.c1799189314@nixpkgs.nixlore.dev>
In-Reply-To: <265964@nixpkgs.nixlore.dev>
References: <265964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265964#issuecomment-1799189314
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The name suggests a parallel with `lib.optional : Bool -> a -> List a`, but there isn't one.
> How about `unchecked` instead?

Hmm good point, not a fan of `unchecked` though, makes me ask the question what property is not being checked, and whether this is an unsafe operation.

Some other ideas:
- `lib.fileset.optionalIfExists ./generated.o` -> Meh, it's not optional if it does exist, then it's definitely included
- `lib.fileset.ifExists ./generated.o` -> If it exists then what? Does this return a bool?
- `lib.fileset.try ./generated.o` -> Doesn't say what is being tried
- `lib.fileset.tryCoerce ./generated.o` -> Does make sense, but maybe a bit too odd of a word
- `lib.fileset.tryFrom ./generated.o` -> Not bad imo, nicer word than coerce
- `lib.fileset.maybe ./generated.o` -> Not bad imo, though it doesn't match Haskell's `maybe`
- `lib.fileset.maybeMissing ./generated.o` -> A bit more explicit, but a bit long

I think I like `lib.fileset.tryFrom` the most, which could also lead to a `lib.fileset.from` that does coercion but fails for missing files in case that's ever needed.

> OT: I would quite like to have `fileset.optional : Bool -> FileSet -> FileSet` such that `optional false x == fileset.empty`.

Oh that sounds nice, should be fairly easy to add too.
