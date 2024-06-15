From: "Michal-Atlas" <Michal-Atlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lisp-modules: Add coalton
Date: Sat, 15 Jun 2024 15:46:43 +0000
Message-ID: <319688.c2170000191@nixpkgs.nixlore.dev>
In-Reply-To: <319688@nixpkgs.nixlore.dev>
References: <319688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319688#issuecomment-2170000191
X-GitHub-Login: Michal-Atlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nagy `EConst` isn't part of the language itself, it's an example from a [snippet](https://github.com/coalton-lang/coalton/blob/38b8cf0cf6b41f93a19e66ef5221d48b5affd1e3/README.md?plain=1#L21) just above the block where I presume you took it from, if you load in that code then the example works as it should.

```lisp
* (load "expr.lisp")
* (in-package #:coalton-user)
* (coalton-toplevel (define (square x) (E* x x)))

* (coalton (dt (E+ (square (EVar t)) (Econst 1))))

#.(E+ #.(E+ #.(E* #.(ECONST 1) #.(EVAR :|t|)) #.(E* #.(EVAR :|t|) #.(ECONST 1))) #.(ECONST 0))
* (type-of 'square)

∀ :A. ((EXPR :A) → (EXPR :A))
```

Thanks for checking it out, the `Package PARSER does not exist.
` isn't exactly calming.
Just checked that the Guix package also does this, I guess it's upstream, or something, luckily doesn't seem to actually be a problem.
