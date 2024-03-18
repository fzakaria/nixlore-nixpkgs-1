From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Improve error messages by removing `checkDependencyList` in `stdenv.mkDerivation`
Date: Mon, 18 Mar 2024 18:34:59 +0000
Message-ID: <293560.c2004658476@nixpkgs.nixlore.dev>
In-Reply-To: <293560@nixpkgs.nixlore.dev>
References: <293560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293560#issuecomment-2004658476
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's important to distinguish between developer-facing errors and user-facing errors:

- User-facing errors are caused by the user using some function in the wrong way. These should be understandable and fixable by just reading a custom error message given with `throw` and adjusting the function call. Think of these like compiler errors. These messages can be tested as well to ensure that we can guarantee good error messages for certain cases. Users shouldn't have to enable and read stack traces to understand what went wrong, that gets tricky really quickly, especially because error traces can change considerably over time. It's a bit unfortunate how newer Nix versions print part of the stack trace by default, adding a lot of noise but rarely being useful.

- Developer-facing errors are for mistakes not caused by the user, internal to the function. These can be very hard to fix, so you need a lot of context where `--show-trace` can help a lot. They need to be fixed by changing the function and it doesn't make sense to test for these.

Check out how [`lib.fileset`](https://github.com/NixOS/nixpkgs/blob/46a8fba56ed058490240ab7dfef9b034b25bf843/lib/fileset/default.nix) does it for example: All user errors are `throw`s with pretty good context to fix the problem.

While it's nice that stack traces now show the location of unexpected values, it would be even better if this would be exposed with e.g. `builtins.unsafeGetPos`, such that it can be used for all user-facing error messages, instead of functions having to give up on user-facing errors just for that feature.
