From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: diagram explaining what it means for a dependency to be propagated
Date: Tue, 05 Dec 2023 15:15:45 +0000
Message-ID: <271797.rc1415790112@nixpkgs.nixlore.dev>
In-Reply-To: <271797.rc1414563989@nixpkgs.nixlore.dev>
References: <271797@nixpkgs.nixlore.dev> <271797.rc1414563989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271797#discussion_r1415790112
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/propagation.svg b/doc/stdenv/propagation.svg

@infinisil `hello` is also a necessary derivation, and your example does not include an example of where propagation ends.

> It's a "relationship graph" rather than an information flow graph?

Let's preserve that. We shouldn't have to overload the reader with code.
Nonetheless, I think realistic names are helpful. That way we also get to skip "drv" which is not really what the relationship is about, and "dep" which hints of a relation rather than a single object.

I'd previously thought of this as an example, but something like `nixos-system-path` (`buildEnv`) doesn't use `*Inputs` anyway.

```
git -> curl -> openssl
git -> openssl   # propagatable
nixos-system-path -> git
```

A better fit would be something involving a compiler, but gcc's dependencies don't seem so helpful.

```
clang -> clang-lib -> llvm-lib
clang -> llvm-lib
libpng -> clang
```

This is certainly a case where llvm-lib does not need to be propagated to libpng, because libpng will not link against it, and for cross it can't.
